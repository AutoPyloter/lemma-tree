#!/usr/bin/env python3
"""
Lemma Ağacı yönetim aracı.

  python scripts/lt.py kontrol            # tüm kuralları denetle (CI bunu çalıştırır)
  python scripts/lt.py kok                # LemmaTree.lean kök dosyasını yeniden üret
  python scripts/lt.py katalog            # docs/KATALOG.md, docs/AGAC.md, docs/katalog.json üret
  python scripts/lt.py yeni ...           # yeni lemma dosyası şablonu oluştur
  python scripts/lt.py terfi TARIH NO ... # günlük adaylardan birini kütüphaneye taşı

Yalnızca Python standart kütüphanesini kullanır.
"""
import argparse
import datetime as dt
import json
import os
import re
import sys
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LIB = "LemmaTree"
LIB_DIR = os.path.join(ROOT, LIB)
ROOT_FILE = os.path.join(ROOT, f"{LIB}.lean")

REQUIRED = ["id", "name", "author", "github", "date", "method", "mathlib", "tags"]
METHODS = {"kesif-motoru-v1", "elle", "elle-turetim", "yapay-zeka", "karisik", "turetme-motoru", "kanit-motoru-v3"}
FORBIDDEN = {
    "sorry": "kanıt eksik (`sorry`)",
    "admit": "kanıt eksik (`admit`)",
    "axiom": "yeni aksiyom eklenemez",
    "native_decide": "`native_decide` derleyiciye güvenir; kullanılmaz",
    "implemented_by": "`implemented_by` kullanılamaz",
}
LEVELS = [("🍎", "Meyve"), ("🌳", "Gövde"), ("🌿", "Dal"), ("🌱", "Tohum")]
ID_RE = re.compile(r"^LT-(\d{4,})$")
AREA_RE = re.compile(r"^[A-Z][A-Za-z0-9]*$")


# ---------------------------------------------------------------- ayrıştırma
def strip_comments(src):
    src = re.sub(r"/-.*?-/", " ", src, flags=re.S)
    return re.sub(r"--[^\n]*", " ", src)


def parse_meta(src):
    m = re.search(r"/-!(.*?)-/", src, flags=re.S)
    if not m:
        return None
    block = m.group(1)
    mm = re.search(r"^---\s*$(.*?)^---\s*$", block, flags=re.S | re.M)
    if not mm:
        return None
    meta = {}
    for line in mm.group(1).strip().splitlines():
        if ":" not in line:
            continue
        k, v = line.split(":", 1)
        v = v.strip()
        if v.startswith("[") and v.endswith("]"):
            v = [t.strip() for t in v[1:-1].split(",") if t.strip()]
        meta[k.strip()] = v
    title = re.search(r"^#\s*LT-\d+\s*·\s*(.+)$", block, flags=re.M)
    meta["_title"] = title.group(1).strip() if title else ""
    return meta


def module_of(path):
    rel = os.path.relpath(path, ROOT)[:-5]
    return rel.replace(os.sep, ".")


def lemma_files():
    out = []
    for d, _, fs in os.walk(LIB_DIR):
        for f in fs:
            if f.endswith(".lean"):
                out.append(os.path.join(d, f))
    return sorted(out)


def parse_decls(src):
    code = strip_comments(src)
    ns = re.findall(r"^\s*namespace\s+(\S+)", code, flags=re.M)
    decls = re.findall(r"^\s*(private\s+)?(?:@\[[^\]]*\]\s*)?(theorem|lemma)\s+([^\s(:{\[]+)",
                       code, flags=re.M)
    public = [d[2] for d in decls if not d[0]]
    return ns, public, code


def statement_of(src, name):
    """theorem adı ile `:=` arasındaki metin (değişkenler + ifade)."""
    code = strip_comments(src)
    m = re.search(rf"(?:theorem|lemma)\s+{re.escape(name)}\s+(.*?):=", code, flags=re.S)
    return " ".join(m.group(1).split()) if m else None


def load_all():
    items = []
    for p in lemma_files():
        src = open(p, encoding="utf-8").read()
        meta = parse_meta(src) or {}
        ns, public, code = parse_decls(src)
        imports = re.findall(r"^import\s+(\S+)", src, flags=re.M)
        items.append({
            "path": os.path.relpath(p, ROOT), "module": module_of(p), "src": src, "code": code,
            "meta": meta, "ns": ns, "public": public,
            "deps": [i for i in imports if i.startswith(LIB + ".")],
        })
    return items


# ---------------------------------------------------------------- kök dosya
def root_text(items):
    lines = ["-- Bu dosya `python scripts/lt.py kok` ile otomatik üretilir. Elle düzenlemeyin.",
             ""]
    lines += [f"import {it['module']}" for it in sorted(items, key=lambda i: i["module"])]
    return "\n".join(lines) + "\n"


def cmd_kok(_args=None, quiet=False):
    txt = root_text(load_all())
    with open(ROOT_FILE, "w", encoding="utf-8") as f:
        f.write(txt)
    if not quiet:
        print(f"{LIB}.lean güncellendi.")


# ---------------------------------------------------------------- kontrol
def cmd_kontrol(_args=None):
    items = load_all()
    errs = []
    ids, names, stmts = {}, {}, {}
    for it in items:
        p, meta = it["path"], it["meta"]
        fname = os.path.basename(p)[:-5]
        parts = p.split(os.sep)[1:-1]
        if not parts:
            errs.append(f"{p}: lemma dosyaları bir alan klasöründe olmalı (ör. {LIB}/Nat/TSub/).")
        for a in parts:
            if not AREA_RE.match(a):
                errs.append(f"{p}: alan klasör adı '{a}' BüyükHarfleBaşlamalı (PascalCase).")
        if not meta:
            errs.append(f"{p}: üst bilgi (metadata) bloğu yok. Şablon için `lt.py yeni` kullanın.")
            continue
        for k in REQUIRED:
            if not meta.get(k):
                errs.append(f"{p}: üst bilgide '{k}' alanı eksik.")
        lid = meta.get("id", "")
        m = ID_RE.match(lid)
        if not m:
            errs.append(f"{p}: id '{lid}' biçimi LT-0001 olmalı.")
        elif fname != "LT" + m.group(1):
            errs.append(f"{p}: dosya adı id ile aynı olmalı (LT{m.group(1)}.lean).")
        if lid in ids:
            errs.append(f"{p}: id {lid} zaten {ids[lid]} tarafından kullanılıyor. "
                        f"Yeni numara için `lt.py yeni` kullanın.")
        ids[lid] = p
        if meta.get("method") and meta["method"] not in METHODS:
            errs.append(f"{p}: method '{meta['method']}' geçersiz. Seçenekler: {sorted(METHODS)}")
        try:
            dt.date.fromisoformat(str(meta.get("date", "")))
        except ValueError:
            errs.append(f"{p}: date YYYY-AA-GG biçiminde olmalı.")
        if not it["meta"].get("_title"):
            errs.append(f"{p}: başlık satırı '# LT-XXXX · Başlık' biçiminde olmalı.")
        for tok, why in FORBIDDEN.items():
            if re.search(rf"\b{tok}\b", it["code"]):
                errs.append(f"{p}: {why}.")
        if len(it["public"]) != 1:
            errs.append(f"{p}: dosyada tam olarak BİR genel (public) teorem olmalı, "
                        f"bulunan: {it['public']}. Yardımcı lemmalar `private` olmalı.")
        else:
            full = ".".join(it["ns"] + [it["public"][0]]) if it["ns"] else it["public"][0]
            if meta.get("name") and meta["name"] != full:
                errs.append(f"{p}: üst bilgideki name '{meta['name']}' ile teoremin tam adı "
                            f"'{full}' aynı değil.")
            if not full.startswith(LIB + "."):
                errs.append(f"{p}: teorem `{LIB}` ad alanında olmalı (namespace {LIB}.…).")
            if full in names:
                errs.append(f"{p}: '{full}' adı zaten {names[full]} içinde var.")
            names[full] = p
            st = statement_of(it["src"], it["public"][0])
            if st:
                if st in stmts:
                    errs.append(f"{p}: aynı ifade zaten {stmts[st]} içinde kanıtlanmış.")
                stmts[st] = p
        for d in it["deps"]:
            if not os.path.exists(os.path.join(ROOT, d.replace(".", os.sep) + ".lean")):
                errs.append(f"{p}: içe aktarılan '{d}' bulunamadı.")
    if os.path.exists(ROOT_FILE):
        if open(ROOT_FILE, encoding="utf-8").read() != root_text(items):
            errs.append(f"{LIB}.lean güncel değil: `python scripts/lt.py kok` çalıştırın.")
    else:
        errs.append(f"{LIB}.lean yok: `python scripts/lt.py kok` çalıştırın.")
    if errs:
        print("❌ Kurallar ihlal edildi:\n")
        for e in errs:
            print("  •", e)
        print(f"\nToplam {len(errs)} sorun. Ayrıntı: KURALLAR.md")
        sys.exit(1)
    print(f"✅ {len(items)} lemma tüm kurallara uyuyor.")


# ---------------------------------------------------------------- katalog
def graph(items):
    by_mod = {it["module"]: it for it in items}
    users = defaultdict(list)
    for it in items:
        for d in it["deps"]:
            if d in by_mod:
                users[d].append(it["module"])
    gen = {}

    def generation(mod):
        if mod in gen:
            return gen[mod]
        ds = [d for d in by_mod[mod]["deps"] if d in by_mod]
        gen[mod] = 0 if not ds else 1 + max(generation(d) for d in ds)
        return gen[mod]
    for m in by_mod:
        generation(m)
    return by_mod, users, gen


def level_of(it, nusers):
    mathlib = str(it["meta"].get("mathlib", "none")).lower()
    if mathlib.startswith("upstreamed") or mathlib.startswith("merged"):
        return LEVELS[0]
    if nusers >= 5:
        return LEVELS[1]
    if nusers >= 1:
        return LEVELS[2]
    return LEVELS[3]


def cmd_katalog(_args=None):
    items = load_all()
    by_mod, users, gen = graph(items)
    rows = []
    for it in items:
        mod, meta = it["module"], it["meta"]
        lv = level_of(it, len(users[mod]))
        rows.append({
            "id": meta.get("id"), "baslik": meta.get("_title"), "ad": meta.get("name"),
            "alan": "/".join(it["path"].split(os.sep)[1:-1]), "yol": it["path"],
            "yazar": meta.get("author"), "github": meta.get("github"), "tarih": meta.get("date"),
            "yontem": meta.get("method"), "mathlib": meta.get("mathlib"),
            "etiketler": meta.get("tags", []),
            "ifade": statement_of(it["src"], it["public"][0]) if it["public"] else None,
            "bagimliliklar": [by_mod[d]["meta"].get("id") for d in it["deps"] if d in by_mod],
            "kullananlar": [by_mod[u]["meta"].get("id") for u in users[mod]],
            "nesil": gen[mod], "seviye": f"{lv[0]} {lv[1]}",
        })
    rows.sort(key=lambda r: r["id"] or "")
    # Sadelik: "aynı basit şeyin iki kılığı" olan eşitlikleri işaretle (scripts/sadelik.py)
    try:
        sys.path.insert(0, os.path.join(ROOT, "scripts"))
        import sadelik
        for r in rows:
            m = re.match(r"^\(([a-z ]+) : Nat\) : (.*)$", (r["ifade"] or "").strip())
            r["onemsiz"] = False
            if m and " = " in m.group(2):
                u, v = m.group(2).split(" = ", 1)
                r["onemsiz"] = bool(sadelik.icerik_yok(u.strip(), v.strip()))
    except Exception as e:  # numpy yoksa vb. katalog yine üretilsin
        print(f"(sadelik ölçülemedi: {e})")
    os.makedirs(os.path.join(ROOT, "docs"), exist_ok=True)
    with open(os.path.join(ROOT, "docs", "katalog.json"), "w", encoding="utf-8") as f:
        json.dump(rows, f, ensure_ascii=False, indent=1)

    authors = sorted({r["github"] for r in rows if r["github"]})
    counts = defaultdict(int)
    for r in rows:
        counts[r["seviye"]] += 1
    maxgen = max([r["nesil"] for r in rows], default=0)
    n_onemsiz = sum(1 for r in rows if r.get("onemsiz"))
    stat = (f"**{len(rows)}** lemma (**{len(rows) - n_onemsiz}** içerik taşıyan, {n_onemsiz} sadeleşen) · "
            f"**{len(authors)}** katkıcı · en derin nesil: **{maxgen}** · "
            + " · ".join(f"{e} {n}: **{counts[f'{e} {n}']}**" for e, n in LEVELS))

    # Etkileşimli ağaç sayfası (docs/agac.html)
    sablon = os.path.join(ROOT, "scripts", "agac_sablon.html")
    if os.path.exists(sablon):
        keep = ("id", "baslik", "ifade", "alan", "seviye", "nesil", "bagimliliklar", "kullananlar",
                "yontem", "tarih", "mathlib", "onemsiz")
        veri = json.dumps([{k: r.get(k) for k in keep} for r in rows], ensure_ascii=False,
                          separators=(",", ":")).replace("</", "<\\/")
        son = max((str(r["tarih"]) for r in rows), default="")
        html = open(sablon, encoding="utf-8").read()
        html = html.replace("/*VERI*/[]", veri).replace("/*META*/{}", json.dumps({"uretim": son}))
        with open(os.path.join(ROOT, "docs", "agac.html"), "w", encoding="utf-8") as f:
            f.write(html)

    # Aday istatistikleri ve açık varsayımlar
    import glob
    lib_stmts = {" ".join((r["ifade"] or "").rsplit(") :", 1)[-1].split()) for r in rows}
    ns = nc = npr = nready = 0
    vars_ = {}
    for pth in sorted(glob.glob(os.path.join(ROOT, "adaylar", "*", "adaylar.json"))):
        key = os.path.basename(os.path.dirname(pth))
        d = json.load(open(pth, encoding="utf-8"))
        ns += 1
        for c in d.get("adaylar", []):
            nc += 1
            if c.get("lean_kanit"):
                npr += 1
                nready += c.get("mathlib") == "yok"
            elif c.get("sayisal") == "100k-gecti" and " ".join(c["lean"].split()) not in lib_stmts:
                vars_.setdefault(c["lean"], key)
    npromoted = sum(1 for it in items if re.search(r"Günlük keşif|Keşif oturumu|Keşif motoru",
                                                    it["src"]))
    adstat = (f"📊 **{ns}** keşif oturumu · **{nc}** aday · **{npr}** Lean kanıtladı · "
              f"**{nready}** terfiye hazırdı · **{npromoted}** kütüphaneye alındı · "
              f"**{len(vars_)}** [açık varsayım](docs/VARSAYIMLAR.md)")
    V = ["# Açık Varsayımlar", "",
         "> Otomatik üretilir. Keşif motorunun bulduğu, **100.000 rastgele girdide hiç karşı örneği "
         "çıkmayan** ama Lean'in hazır taktiklerinin henüz kanıtlayamadığı özdeşlikler.", "",
         "Bunlar **doğru olduğu kanıtlanmamış** tahminlerdir. Birini kanıtlarsan "
         "`python scripts/lt.py yeni ...` ile kütüphaneye ekle; yanlış olduğunu gösteren bir karşı "
         "örnek bulursan issue aç. İkisi de değerli katkıdır.", "",
         f"Toplam: **{len(vars_)}**", "", "| Özdeşlik (Lean) | İlk görüldüğü oturum |", "|---|---|"]
    for lean, key in sorted(vars_.items(), key=lambda kv: (kv[1], kv[0])):
        V.append(f"| `{lean.replace('|', chr(92) + '|')}` | [{key}](../adaylar/{key}/README.md) |")
    with open(os.path.join(ROOT, "docs", "VARSAYIMLAR.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(V) + "\n")

    # KATALOG.md
    by_area = defaultdict(list)
    for r in rows:
        by_area[r["alan"]].append(r)
    L = ["# Lemma Kataloğu", "",
         "> Bu dosya `python scripts/lt.py katalog` ile otomatik üretilir. Elle düzenlemeyin.", "",
         stat, "", "Seviyeler: 🌱 Tohum (henüz kullanılmadı) · 🌿 Dal (1–4 lemma kullanıyor) · "
         "🌳 Gövde (5+ lemma kullanıyor) · 🍎 Meyve (Mathlib'e kabul edildi). "
         "⚪ = içerik taşımayan eşitlik: iki yanı aynı basit ifadeye iniyor daha genel bir sonucun keyfi özel durumu ya da yalnızca 0/1 sınır davranışı (`scripts/sadelik.py`). "
         "Ayrıntı: [YONETIM.md](../YONETIM.md)", ""]
    L += ["| Alan | Lemma | 🌿 Dal + 🌳 Gövde |", "|---|---|---|"]
    for area in sorted(by_area):
        rs = by_area[area]
        L.append(f"| [{area}](#{area.lower().replace('/', '')}) | {len(rs)} | "
                 f"{sum(1 for r in rs if r['seviye'] in ('🌿 Dal', '🌳 Gövde'))} |")
    L.append("")
    for area in sorted(by_area):
        L += [f"## {area}", "", "| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |",
              "|---|---|---|---|---|---|---|"]
        for r in by_area[area]:
            ifade = (r["ifade"] or "").replace("|", "\\|")
            mark = " ⚪" if r.get("onemsiz") else ""
            L.append(f"| [{r['id']}](../{r['yol']}){mark} | {r['seviye']} | {r['baslik']} | `{ifade}` | "
                     f"{', '.join(r['bagimliliklar']) or '—'} | {', '.join(r['kullananlar']) or '—'} | "
                     f"@{r['github']} |")
        L.append("")
    with open(os.path.join(ROOT, "docs", "KATALOG.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(L))

    # AGAC.md (Mermaid — GitHub doğrudan çizer)
    A = ["# Lemma Ağacı", "",
         "> Otomatik üretilir. Ok yönü: **kullanılan → kullanan**. Kökler (nesil 0) solda.", "",
         "🌳 **Etkileşimli görsel ağaç:** "
         "[tarayıcıda aç](https://htmlpreview.github.io/?https://github.com/AutoPyloter/lemma-tree/blob/main/docs/agac.html) "
         "· GitHub Pages açıksa: https://autopyloter.github.io/lemma-tree/agac.html", "",
         stat, "", "```mermaid", "graph LR"]
    style = {"🌱 Tohum": "tohum", "🌿 Dal": "dal", "🌳 Gövde": "govde", "🍎 Meyve": "meyve"}
    for r in rows:
        nid = r["id"].replace("-", "")
        A.append(f'  {nid}["{r["seviye"].split()[0]} {r["id"]}<br/>{r["baslik"]}"]:::{style[r["seviye"]]}')
    for r in rows:
        for d in r["bagimliliklar"]:
            A.append(f"  {d.replace('-', '')} --> {r['id'].replace('-', '')}")
    A += ["  classDef tohum fill:#eef7ee,stroke:#6a6",
          "  classDef dal fill:#d9f2d9,stroke:#393",
          "  classDef govde fill:#b5e3b5,stroke:#262,stroke-width:2px",
          "  classDef meyve fill:#ffd9d9,stroke:#c33,stroke-width:2px", "```", ""]
    with open(os.path.join(ROOT, "docs", "AGAC.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(A))

    # README istatistik bölümü
    rd = os.path.join(ROOT, "README.md")
    if os.path.exists(rd):
        s = open(rd, encoding="utf-8").read()
        s2 = re.sub(r"(<!-- ISTATISTIK:BASLA -->).*?(<!-- ISTATISTIK:BITIS -->)",
                    lambda m: f"{m.group(1)}\n{stat}\n\n{adstat}\n{m.group(2)}", s, flags=re.S)
        if s2 != s:
            open(rd, "w", encoding="utf-8").write(s2)
    print(f"Katalog üretildi: {len(rows)} lemma.")


# ---------------------------------------------------------------- yeni / terfi
SON_ID = os.path.join(ROOT, ".son_id")


def next_id(items):
    """Bir sonraki ID. Silinmiş lemmaların ID'leri asla yeniden kullanılmaz (.son_id dosyası)."""
    nums = [int(ID_RE.match(it["meta"]["id"]).group(1)) for it in items
            if it["meta"].get("id") and ID_RE.match(it["meta"]["id"])]
    son = int(open(SON_ID).read().strip()) if os.path.exists(SON_ID) else 0
    n = max(nums + [son], default=0) + 1
    with open(SON_ID, "w") as f:
        f.write(f"{n}\n")
    return n


TEMPLATE = """/-
Copyright (c) {year} {author}. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
{imports}
/-!
# {lid} · {title}

`{stmt}`

{note}

---
id: {lid}
name: {ns}.{name}
author: {author}
github: {github}
date: {date}
method: {method}
mathlib: none
tags: [{tags}]
---
-/

namespace {ns}

/-- {title}: `{stmt}` -/
theorem {name} {binders}:
    {stmt} := by
  {proof}

end {ns}
"""


def create(area, name, title, stmt, binders, author, github, method, tags, proof, imports, note):
    items = load_all()
    num = next_id(items)
    lid = f"LT-{num:04d}"
    parts = area.strip("/").split("/")
    for a in parts:
        if not AREA_RE.match(a):
            sys.exit(f"Alan adı '{a}' PascalCase olmalı (ör. Nat/TSub, Int/Abs, Fib).")
    d = os.path.join(LIB_DIR, *parts)
    os.makedirs(d, exist_ok=True)
    path = os.path.join(d, f"LT{num:04d}.lean")
    ns = f"{LIB}." + parts[0]
    txt = TEMPLATE.format(
        year=dt.date.today().year, author=author, github=github, lid=lid, title=title,
        stmt=stmt, ns=ns, name=name, date=dt.date.today().isoformat(), method=method,
        tags=", ".join(tags), binders=(binders + " ") if binders else "", proof=proof,
        imports="".join(f"import {i}\n" for i in imports), note=note)
    with open(path, "w", encoding="utf-8") as f:
        f.write(txt)
    cmd_kok(quiet=True)
    print(f"Oluşturuldu: {os.path.relpath(path, ROOT)}  ({lid}, {ns}.{name})")
    return path


def cmd_yeni(a):
    create(a.alan, a.ad, a.baslik, a.ifade, a.degiskenler, a.yazar, a.github, a.yontem,
           a.etiket or [], "sorry  -- TODO: kanıtı yazın (sorry ile PR kabul edilmez)",
           a.ice_aktar or [], a.not_ or "Açıklama: bu lemma neden ilginç / nerede işe yarar?")


def cmd_terfi(a):
    p = os.path.join(ROOT, "adaylar", a.tarih, "adaylar.json")
    data = json.load(open(p, encoding="utf-8"))
    cand = next((c for c in data["adaylar"] if c["no"] == a.no), None)
    if not cand:
        sys.exit(f"{a.tarih} tarihli adaylarda {a.no} numarası yok.")
    if not cand.get("lean_kanit"):
        sys.exit("Bu aday Lean'de kanıtlanmamış; terfi edilemez.")
    if cand["lean"].count("=") == 1:
        import agac_yenilik
        # Adayın kendisi de "bilinen yasa" listesinde; kendisiyle eşleşmesin.
        kendi = f"{a.tarih}#{a.no}"
        dz = agac_yenilik.Dizin([y for y in agac_yenilik.bilinen_yasalar() if y[0] != kendi])
        r = agac_yenilik.neden(*(x.strip() for x in cand["lean"].split("=")), dz=dz)
        if r:
            print(f"⚠️  Ağaç yenilik testi bu adayı yeni saymıyor ({r}). Terfi yine de yapılıyor; "
                  "karar sizin (scripts/agac_yenilik.py).")
    vs = cand["degiskenler"]
    create(a.alan, a.ad, a.baslik, cand["lean"], f"({' '.join(vs)} : Nat)" if vs else "",
           a.yazar, a.github, "kesif-motoru-v1", a.etiket or [], cand["lean_kanit"],
           [] if cand["lean_kanit"] == "omega" else ["Mathlib.Tactic"],
           f"Günlük keşif {a.tarih}, aday {a.no}. Mathlib taraması: {cand.get('mathlib', '?')}.")


def main():
    ap = argparse.ArgumentParser(description="Lemma Ağacı yönetim aracı")
    sp = ap.add_subparsers(dest="komut", required=True)
    sp.add_parser("kontrol").set_defaults(f=cmd_kontrol)
    sp.add_parser("kok").set_defaults(f=cmd_kok)
    sp.add_parser("katalog").set_defaults(f=cmd_katalog)

    y = sp.add_parser("yeni", help="yeni lemma şablonu")
    y.add_argument("--alan", required=True, help="ör. Nat/TSub")
    y.add_argument("--ad", required=True, help="Lean adı, Mathlib kuralıyla: sub_add_comm_foo")
    y.add_argument("--baslik", required=True)
    y.add_argument("--ifade", required=True, help='ör. "(x - y) + y = max x y"')
    y.add_argument("--degiskenler", default="", help='ör. "(x y : Nat)"')
    y.add_argument("--yazar", required=True)
    y.add_argument("--github", required=True)
    y.add_argument("--yontem", default="elle", choices=sorted(METHODS))
    y.add_argument("--etiket", nargs="*")
    y.add_argument("--ice-aktar", nargs="*", dest="ice_aktar",
                   help="kullanılan lemma modülleri, ör. LemmaTree.Nat.TSubMaxMin.LT0001")
    y.add_argument("--not", dest="not_")
    y.set_defaults(f=cmd_yeni)

    t = sp.add_parser("terfi", help="günlük adayı kütüphaneye taşı")
    t.add_argument("tarih"); t.add_argument("no", type=int)
    t.add_argument("--alan", required=True); t.add_argument("--ad", required=True)
    t.add_argument("--baslik", required=True)
    t.add_argument("--yazar", required=True); t.add_argument("--github", required=True)
    t.add_argument("--etiket", nargs="*")
    t.set_defaults(f=cmd_terfi)

    a = ap.parse_args()
    a.f(a)


if __name__ == "__main__":
    main()

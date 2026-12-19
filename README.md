# 🌳 Lemma Ağacı · Lemma Tree

**Kanıtlanmış lemmalardan dallanarak büyüyen, Lean 4 ile denetlenen açık bir özdeşlik kütüphanesi.**
*An open, Lean‑verified library of identities that grows by branching: every new lemma can stand on the ones before it.*

[![CI](https://github.com/AutoPyloter/lemma-tree/actions/workflows/ci.yml/badge.svg)](https://github.com/AutoPyloter/lemma-tree/actions/workflows/ci.yml)
[![Günlük keşif](https://github.com/AutoPyloter/lemma-tree/actions/workflows/gunluk.yml/badge.svg)](https://github.com/AutoPyloter/lemma-tree/actions/workflows/gunluk.yml)

<!-- ISTATISTIK:BASLA -->
**249** lemma (**178** içerik taşıyan, 71 sadeleşen) · **1** katkıcı · en derin nesil: **7** · 🍎 Meyve: **0** · 🌳 Gövde: **7** · 🌿 Dal: **80** · 🌱 Tohum: **162**

📊 **141** keşif oturumu · **722** aday · **413** Lean kanıtladı · **269** terfiye hazırdı · **130** kütüphaneye alındı · **300** [açık varsayım](docs/VARSAYIMLAR.md)
<!-- ISTATISTIK:BITIS -->

📚 [Katalog](docs/KATALOG.md) · 🌳 [Ağaç görünümü](docs/AGAC.md) · 🖼️ [Etkileşimli ağaç](https://htmlpreview.github.io/?https://github.com/AutoPyloter/lemma-tree/blob/main/docs/agac.html) · 📅 [Keşif günlüğü](docs/GUNLUK.md) · ❓ [Açık varsayımlar](docs/VARSAYIMLAR.md) · 📜 [Kurallar](KURALLAR.md) · 🤝 [Katkı rehberi](CONTRIBUTING.md) · 🏛️ [Yönetim](YONETIM.md) · 🗺️ [Yol haritası](YOL_HARITASI.md)

---

## Fikir

Matematikte büyük kanıtlar, küçük ve doğru parçaların üst üste konmasıyla kurulur. Lemma Ağacı bu parçaları toplar:

1. **Keşfet** — İnsanlar, yapay zekâ ya da [keşif motoru](kesif/) yeni özdeşlikler önerir.
2. **Kanıtla** — Her lemma Lean 4'te kanıtlanır. Kanıtı derlenmeyen hiçbir şey kütüphaneye giremez.
3. **Ayıkla** — Mathlib'de zaten bulunan ya da önemsiz olan lemmalar elenir.
4. **Dallan** — Yeni lemmalar eskileri kullanarak kanıtlanır. Kullanılan lemma büyür: 🌱 Tohum → 🌿 Dal → 🌳 Gövde → 🍎 Meyve (Mathlib'e kabul).

Hakem Lean'dir. Bu yüzden birbirini tanımayan insanlar birbirine güvenmek zorunda kalmadan aynı kütüphaneye katkı verebilir.

## Her gün bir şey büyür

[`gunluk.yml`](.github/workflows/gunluk.yml) iş akışı 3 saatte bir (günde 8 kez), her seferinde farklı rastgele bir işlem kümesi seçer (`+ − max min × gcd lcm %` içinden; çalıştırmaların dörtte biri 2 işlemle daha derin, boyut 9 arama yapar), keşif motorunu çalıştırır, adayları Lean'de kanıtlar, Mathlib'de arar ve sonucu bir **Pull Request** olarak açıp `adaylar/` klasörüne birleştirir. Tek kişi çalışsa bile ağaç her gün biraz büyür. Adaylar kütüphaneye **otomatik girmez**; bir insan beğendiğini `lt.py terfi` ile taşır.

## Hızlı başlangıç

```bash
# 1) Lean'i kur (elan): https://lean-lang.org/install
git clone https://github.com/AutoPyloter/lemma-tree && cd lemma-tree
lake exe cache get        # Mathlib'in hazır derlemelerini indir (birkaç dakika)
lake build                # tüm kütüphaneyi derle ve denetle

# 2) Kuralları denetle ve kataloğu üret
python scripts/lt.py kontrol
python scripts/lt.py katalog

# 3) Kendi keşfini yap
pip install numpy z3-solver
python kesif/kesif.py --ops + - max min --boyut 7 --z3
python scripts/gunluk.py            # bugünün keşfi (Lean gerektirir)
```

Yeni lemma eklemek için: [CONTRIBUTING.md](CONTRIBUTING.md).

## Depo yapısı

```
lemma-tree/
├── LemmaTree.lean              ← kök dosya (otomatik üretilir)
├── LemmaTree/                  ← KÜTÜPHANE: her lemma kendi dosyasında
│   └── Nat/                    ← alan (tür)
│       ├── TSub/               ← alt alan (kesik çıkarma)
│       │   └── LT0017.lean     ← tek lemma = tek dosya, adı ID'si
│       ├── MaxMin/
│       └── TSubMaxMin/
├── adaylar/                    ← günlük keşif adayları (kütüphane DEĞİL)
│   └── 2026-12-09/  README.md · adaylar.json · Adaylar.lean
├── kesif/kesif.py              ← keşif motoru
├── scripts/
│   ├── lt.py                   ← kontrol · kok · katalog · yeni · terfi
│   ├── yenilik.py              ← Mathlib'e karşı yenilik taraması
│   ├── agac_yenilik.py         ← ağaca karşı yenilik testi (Lean'den önce eler)
│   ├── gunluk.py               ← günlük keşif hattı
│   └── leanutil.py
├── docs/   KATALOG.md · AGAC.md · GUNLUK.md · katalog.json   (otomatik)
└── .github/ workflows/ (ci · katalog · gunluk) · şablonlar
```

## Bir lemma dosyası neye benzer?

```lean
/-!
# LT-0001 · Ardışık kesik farkların toplamı

`(x - y) + (y - z) = max x y - min y z`
---
id: LT-0001
name: LemmaTree.Nat.sub_add_sub_eq_max_sub_min
author: Abdulkadir Özcan
github: AutoPyloter
date: 2026-12-09
method: kesif-motoru-v1
mathlib: none
tags: [tsub, max, min]
---
-/
namespace LemmaTree.Nat

theorem sub_add_sub_eq_max_sub_min (x y z : Nat) :
    (x - y) + (y - z) = max x y - min y z := by
  omega

end LemmaTree.Nat
```

Kim buldu, ne zaman buldu, nasıl buldu ve neye dayanıyor: hepsi dosyanın içinde ve git geçmişinde kalıcı olarak kayıtlı.

---

## English summary

**Lemma Tree** is a community library of small, Lean 4–verified identities, one lemma per file, each with author, date and discovery method recorded in its header. Lemmas that other lemmas build on rise through levels (🌱 Seed → 🌿 Branch → 🌳 Trunk → 🍎 Fruit = upstreamed to Mathlib). Every pull request is checked by CI: Lean must compile it with no `sorry`/axioms, the metadata must be valid, and a novelty scan with `exact?` rejects statements already in Mathlib. A daily GitHub Action runs a QuickSpec‑style discovery engine on a random operator set and opens a PR with fresh, Lean‑proved candidates for humans to review. Documentation is in Turkish first; English contributions and issues are welcome.

## Lisans

[Apache 2.0](LICENSE) — Mathlib ile aynı lisans; böylece iyi lemmalar Mathlib'e taşınabilir.

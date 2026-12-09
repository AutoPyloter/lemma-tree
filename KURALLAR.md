# 📜 Kurallar

> *English: one lemma per file; must compile in Lean with no `sorry`/new axioms; full metadata; not already in Mathlib; not a trivial instance of an existing lemma; honest attribution. CI enforces rules 1–6 automatically.*

Bu kurallar kütüphanenin güvenilir ve faydalı kalması içindir. **1–6 numaralı kurallar CI tarafından otomatik denetlenir**; ihlal eden PR birleştirilemez. 7–10 numaralı kurallar insan gözden geçirmesiyle uygulanır.

## Altın kural

**Lean derlemiyorsa yoktur.** Bir lemmanın doğru olduğuna dair tek kanıt, Lean'in onu kabul etmesidir. Sayısal test, z3, "bariz" demek ya da bir makalede yazması yetmez.

## Otomatik denetlenen kurallar

**1. Eksiksiz kanıt.** `sorry`, `admit`, yeni `axiom`, `native_decide` ve `implemented_by` yasaktır. Kanıt yalnızca Lean çekirdeği ve Mathlib'in standart aksiyomlarına dayanmalıdır.

**2. Bir dosya, bir lemma.** Her dosyada tam olarak bir genel (`public`) teorem bulunur. Kanıta yardımcı küçük lemmalar `private` olmalıdır. Kullanılmaya değer bir yardımcı lemma ayrı bir dosyaya, kendi ID'siyle konur.

**3. Eksiksiz üst bilgi.** Her dosyanın başında şu alanlar bulunur: `id`, `name`, `author`, `github`, `date`, `method`, `mathlib`, `tags`, ayrıca `# LT-XXXX · Başlık` satırı. En kolay yol: `python scripts/lt.py yeni ...`.

**4. Yenilik.** İfade Mathlib'de tek bir lemmayla (`exact?`) kapanıyorsa ve üst bilgide `mathlib: none` yazıyorsa PR reddedilir. Aynı ifade kütüphanede zaten varsa da reddedilir.

**5. Kimlik ve yer.**
- ID'ler `LT-0001` biçiminde, sırayla ve **kalıcıdır**; asla yeniden kullanılmaz ya da değiştirilmez.
- Dosya adı ID'dir: `LT0042.lean`.
- Dosya bir alan klasöründe durur (`LemmaTree/<Tür>/<AltAlan>/`), klasör adları `PascalCase`.
- Teorem `LemmaTree.<Tür>` ad alanındadır (ör. `LemmaTree.Nat`).

**6. Kök dosya güncel.** `LemmaTree.lean` her lemmayı içe aktarır. `lt.py yeni` ve `lt.py terfi` bunu kendisi günceller; elle dosya eklediyseniz `python scripts/lt.py kok` çalıştırın.

## İnsan gözden geçirmesiyle uygulanan kurallar

**7. Önemsiz örnek değil.** Var olan bir lemmanın sadece değişken adı değiştirilmiş, bir değişkene sabit verilmiş ya da tarafları yer değiştirilmiş hali kabul edilmez. Ölçüt: "Bu lemma yeni bir şey söylüyor mu, ya da bir kanıtı kısaltıyor mu?"

**8. Adlandırma.** Teorem adları [Mathlib adlandırma kurallarını](https://leanprover-community.github.io/contribute/naming.html) izler: ifadeyi soldan sağa okur (`sub_add_sub_eq_max_sub_min`). Başlık her dilde olabilir.

**9. Dürüst atıf.** `author` lemmayı bulan ya da kanıtlayan kişidir. Motorla, yapay zekâyla ya da bir kaynaktan bulunduysa `method` alanı ve açıklama bunu söyler (`kesif-motoru-v1`, `yapay-zeka`, `karisik`). Bilinen bir matematiksel sonucun Lean'e aktarımıysa kaynağı açıklamada belirtin.

**10. Kanıtları değiştirmek serbest, ifadeleri değiştirmek değil.** Bir kanıtı kısaltmak ya da hızlandırmak her zaman hoş karşılanır. Bir lemmanın **ifadesi** başka lemmalar ona dayandığı için değiştirilmez; gerekirse yeni ID ile yeni lemma açılır ve eskisi `deprecated` etiketi alır.

## Yöntem (`method`) değerleri

| Değer | Anlamı |
|---|---|
| `elle` | İnsan buldu ve kanıtladı |
| `elle-turetim` | Kütüphanedeki başka lemmalar birleştirilerek türetildi |
| `kanit-motoru-v3` | Açık varsayım `scripts/leanutil.py` v3 taktikleriyle (grind + ipucu lemmaları, durum ayrımları) otomatik kanıtlandı |
| `turetme-motoru` | `scripts/turet.py` iki lemmayı zincirleyerek otomatik türetti; kütüphane olmadan standart taktiklerle kanıtlanamadığı doğrulandı |
| `kesif-motoru-v1` | Keşif motoru buldu, insan inceledi |
| `yapay-zeka` | Bir yapay zekâ önerdi ya da kanıtladı, insan inceledi |
| `karisik` | Birden fazla yöntem |

## `mathlib` alanı

| Değer | Anlamı |
|---|---|
| `none` | Mathlib'de tek lemma olarak bulunmadı (varsayılan) |
| `benzer: <Mathlib adı>` | Aynı sonuç Mathlib'de başka bir biçimde var (ör. `Nat.dist` tanımıyla). Lemma yine eklenebilir ama bu açıkça yazılır |
| `pr: <bağlantı>` | Mathlib'e PR açıldı |
| `upstreamed: <Mathlib adı>` | Mathlib'e kabul edildi → lemma 🍎 **Meyve** olur |

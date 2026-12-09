# 🗺️ Yol Haritası — Nasıl Büyüyeceğiz?

> *English: growth plan in five phases, from a one‑person daily routine to a community that upstreams lemmas to Mathlib.*

## Evre 0 · Tohum (şimdi) — tek kişiyle bile büyüme

- [x] Depo yapısı, kurallar, otomatik denetim
- [x] Keşif motoru v1 (`+ − max min ×`, doğal sayılar)
- [x] 22 tohum lemma, ilk 2 nesil türetim
- [x] İlk gece: 45 lemma, 3. nesil, ilk 🌳 Gövde (LT-0021)
- [x] Her gün otomatik keşif PR'ı
- [ ] **Günlük alışkanlık:** her gün aday PR'ını birleştir, en az 1 adayı terfi ettir ya da 1 türetim yap
- [ ] İlk 100 lemma

**Ölçüt:** 30 gün kesintisiz günlük kayıt, en az 1 🌳 Gövde lemma.

## Evre 1 · Fide — ilk katkıcılar

- [ ] "İlk katkı" etiketli kolay issue'lar (kanıt kısaltma, başlık çevirisi, alan düzenleme)
- [ ] Türkçe Lean/Mathlib topluluklarında ve üniversite matematik/bilgisayar kulüplerinde tanıtım
- [ ] Lean Zulip'te proje duyurusu (İngilizce özetle)
- [ ] Haftalık "Haftanın Lemması" paylaşımı (katalogdan otomatik seçilebilir)
- [ ] İlk Bahçıvan ataması, `docs/KISILER.md`

**Ölçüt:** 5 farklı katkıcı, 250 lemma.

## Evre 2 · Dal — motoru büyütme

- [x] Yeni işlem: `gcd` (EBOB)
- [ ] Yeni işlemler: `lcm`, `/`, `%`, üs
- [ ] Yeni türler: `Int` (mutlak değer), `Fib`, sonlu toplamlar
- [x] Motor v2: kütüphanedeki lemmaları da "bilinen yasa" olarak budamaya katma
- [ ] `exact?` yerine daha hızlı yenilik taraması (önbellekli arama)
- [ ] Ağaç görünümünü etkileşimli web sayfasına dönüştürme (GitHub Pages)

**Ölçüt:** 3 farklı tür, en derin nesil ≥ 5.

## Evre 3 · Gövde — faydayı kanıtlama

- [ ] **Kanıt kısaltma ölçümü:** Mathlib ya da yarışma problemlerinden seçilen kanıtları, kütüphane lemmalarıyla ve onlarsız yazıp satır/süre karşılaştırması (`docs/FAYDA.md`)
- [ ] Yapay zekâ kanıtlayıcılarının (LLM + Lean) kütüphaneyi kullanarak daha çok problem çözüp çözmediğini ölçme
- [ ] Bulguları kısa bir makale / blog yazısı olarak yayımlama

**Ölçüt:** "Kütüphane şu kanıtları ortalama %X kısaltıyor" diyebilmek.

## Evre 4 · Meyve — Mathlib'e katkı

- [ ] Gövde lemmalarını Mathlib'e PR olarak gönderme
- [ ] Kabul edilen her lemma 🍎 Meyve
- [ ] Mathlib bakımcılarıyla düzenli iletişim

**Ölçüt:** İlk 🍎.

## Büyüme ilkeleri

1. **Her gün küçük adım.** Kesintisiz günlük, büyük ama düzensiz atılımdan değerlidir.
2. **Kalite > sayı.** 1.000 sıradan lemma yerine 100 birbirine dayanan lemma.
3. **Giriş eşiği düşük, kalite eşiği yüksek.** Herkes aday önerebilir; kütüphaneye sadece Lean'den ve kurallardan geçen girer.
4. **Görünür ilerleme.** Katalog, ağaç ve günlük her gün güncellenir; katkı veren herkes adını görür.

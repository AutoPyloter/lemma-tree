# 🗺️ Yol Haritası — Nasıl Büyüyeceğiz?

> *English: growth plan in five phases, from a one‑person daily routine to a community that upstreams lemmas to Mathlib.*

## Evre 0 · Tohum (şimdi) — tek kişiyle bile büyüme

- [x] Depo yapısı, kurallar, otomatik denetim
- [x] Keşif motoru v1 (`+ − max min ×`, doğal sayılar)
- [x] 22 tohum lemma, ilk 2 nesil türetim
- [x] İlk gece (9 Aralık 2026): 91 lemma, 8 alan, 4. nesil, ilk 🌳 Gövde (LT-0021), 24 keşif oturumu
- [x] 9 Aralık 2026 öğle: türetme motoru (`scripts/turet.py`) ilk kez iki lemmayı zincirleyerek, kütüphane olmadan standart taktiklerle kanıtlanamayan 16 eşitlik buldu; 3'ü kütüphaneye alındı (LT-0108..0110). Lemma sayısı 100.
- [x] Her gün otomatik keşif PR'ı
- [ ] **Günlük alışkanlık:** her gün aday PR'ını birleştir, en az 1 adayı terfi ettir ya da 1 türetim yap
- [ ] İlk 100 lemma

**Ölçüt:** 30 gün kesintisiz günlük kayıt, en az 1 🌳 Gövde lemma.

### İlk gecenin dersleri

- **Doğrusal alan doyuyor.** `+ − max min` ile boyut ≤ 7'de yeni ve anlamlı yasa giderek azalıyor; adayların çoğu bilinen yutma yasalarının sabitli biçimleri.
- **Asıl verim doğrusal olmayan alanda** (`*`, `gcd`): motor çok ilginç aday buluyor ama hazır taktikler (`omega`, `ring`, `grind`) çoğunu kanıtlayamıyor. EBOB lemmalarının hepsi elle kanıtlandı.
- **Sıradaki en değerli iş:** gcd ve çarpım için kanıt şablonları (bölünebilirlik antisimetrisi, durum ayrımı) üretip `leanutil.py`'ye eklemek; böylece günlük hat bu adayları da kendisi kanıtlar.

## Evre 1 · Fide — ilk katkıcılar

- [ ] "İlk katkı" etiketli kolay issue'lar (kanıt kısaltma, başlık çevirisi, alan düzenleme)
- [ ] Türkçe Lean/Mathlib topluluklarında ve üniversite matematik/bilgisayar kulüplerinde tanıtım
- [ ] Lean Zulip'te proje duyurusu (İngilizce özetle)
- [ ] Haftalık "Haftanın Lemması" paylaşımı (katalogdan otomatik seçilebilir)
- [ ] İlk Bahçıvan ataması, `docs/KISILER.md`

**Ölçüt:** 5 farklı katkıcı, 250 lemma.

## Evre 2 · Dal — motoru büyütme

- [x] Yeni işlem: `gcd` (EBOB)
- [x] Yeni işlemler: `lcm` (EKOK), `%` (mod)
- [x] Derin arama: 2 işlemle boyut 9
- [x] Asal sayılar teorisi: Euler totient φ(n) (`Nat.totient`)
- [x] Açık varsayımlar listesi + 100.000 girdilik ikinci sayısal test
- [ ] Yeni işlemler: `/`, üs, bölen sayısı σ₀, bölenler toplamı σ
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

### Türetme deneyi v2 (9 Aralık 2026)
`scripts/turet.py --adim 4`, 94 lemmadan 1.430 aday türetti (2 lemmalık: 1.107, 3 lemmalık: 314, 4 lemmalık: 9).
Lean'de 109'u denendi; **kütüphane olmadan kanıtlanamayıp yalnızca zincirle kanıtlananların oranı**:
2 lemmalık zincirde 1/50, 3 lemmalık zincirde **11/50**, 4 lemmalık zincirde 0/9.
Uzun zincirler kütüphaneye daha çok ihtiyaç duyuyor; bu, ağacın değerini ölçmek için izlenecek ana sayı.
En çok kullanılan lemmalar: LT-0041, LT-0049. İlk 3 adımlı türetilmiş lemma: LT-0111.

### Büyüme döngüsü (9 Aralık 2026, öğle)
Türet → Lean (kütüphane kapalı/açık) → farklı ailelerden seç → ağaca ekle → yeni lemmalarla yeniden türet.
Tur 3: 6 lemma (LT-0112..0117) · Tur 4: 5 lemma (LT-0118..0122), hepsi tur 3 lemmalarına dayanıyor ·
Tur 5: 3 lemma (LT-0123..0125), tur 4 lemmalarına dayanıyor. Her turda 3 lemmalık zincirlerin ~%28'i
yalnızca kütüphaneyle kanıtlandı. Ağaç 101 → 115 lemma.

### Ağaç genişliyor (9 Aralık 2026, öğleden sonra)
Üç yeni alan açıldı: **Lcm, Totient, Mod**. Keşif oturumları (φ, %, EKOK) 100 bin sayısal testi geçen ama
otomatik taktiklerin kanıtlayamadığı varsayımlar üretti; bunların kanıtları elle (yapay zekâ yardımıyla) yazıldı
(LT-0126..0131, LT-0134..0137). Bu alanları içeren türetme turunda (tur 6) **66 zincirin 61'i yalnızca kütüphaneyle**
kanıtlandı: standart taktiklerin zorlandığı alanlarda ağaç belirleyici oluyor. Ağaç 115 → 129 lemma.
Ardından 6 totient oturumundan 12 varsayım kanıtlandı, biri (φ(2x) = φ(x)·ebob(x,2)) türetildi; Totient alanı 2 → 15 lemma, ağaç 142 lemma.
Sonra Mod (8 → 15) ve Lcm (4 → 7) dalları büyütüldü; ağaç 153 lemma.
Akşam: zamanlayıcı ve otomatik türetme devrede (155). Yeni tohumlar: ebob(x, yz) = ebob(x, y·(z mod x)), ebob(x, x−y) = ebob(x, min x y), yeni Parity alanı; bunlar türetilebilir aday sayısını 6.475 → 9.703 çıkardı ve 4. nesil EBOB dalına bağlandı (LT-0175). Ağaç 166 lemma.

### Asal sayılar yönü (9 Aralık 2026, akşam)
Hedef büyük asal bulmak değil; asal sayıların **yapısı** hakkında küçük, kanıtlanabilir ilişkiler bulmak.
Keşif motoruna iki işlem eklendi: `minfac` (en küçük asal çarpan, `Nat.minFac`) ve `pi` (π(n), `Nat.primeCounting`);
tablolar 2.000.000'a kadar elekle hesaplanır, Lean tanımlarıyla birebir (minFac 0 = 2, minFac 1 = 1).
İlk denemede bulunan adaylar: `minFac(x·y) = minFac(x·minFac y)`, `minFac(ebob(x,y)) = minFac(ebob(x,y²))`,
`ebob(2, x·y) = ebob(2, minFac x · minFac y)`. Kanıt motoru v3'e asal ipuçlarıyla ayrı bir taktik eklendi.
Sonraki adımlar: ardışık asallar (nth prime), asal aralıkları, kalan sınıfları (p mod 4, p mod 6).

### Verimli arama (10 Aralık 2026, gece)
İki değişiklik: (1) içerik taşımayan adaylar Lean'e hiç gönderilmiyor (0/1 uç durumu, aynı ifadeye inen, keyfi özel durum,
doğrusal/halka sınıfı); (2) işlemler %70 verime göre seçiliyor (son 20 oturum, UCB1 keşif bonusu), %30 rastgele.
İlk 6 oturumda 228 aday Lean'e gitmeden elendi; v3 eleme sonrası adayların ~%38'ini otomatik kanıtladı.
Bu turdan 8 lemma (LT-0190..0197): 4'ü v3 otomatik, 4'ü elle (minFac(xy) = minFac(ekok x y), Öklid adımı, …).

### Toplam (Σ) motoru (10 Aralık 2026, gece)
`kesif/toplam.py`: Σ_{k≤n} f(k,n) ve Σ_{d|n} f(d,n,n/d) toplamlarını birbirleriyle ve n'nin fonksiyonlarıyla (τ, σ dahil)
karşılaştırır; yeniden sıralama, doğrusallık, uç terimler ve Cesàro ailesi elenir. İlk turda motor **Pillai özdeşliğini**
(Σ ebob(n,k) = Σ_{d|n} d·φ(n/d)), φ*φ konvolüsyonunu ve Gauss'un Σφ(d) = n'sini kendi başına buldu; 47 aday
`adaylar/toplam-2026-12-10/` altında. Aynı gece Cesàro teoremi (Σ_{k≤n} F(ebob(n,k)) = Σ_{d|n} F(d)·φ(n/d)) Lean'de kanıtlandı; Pillai, φ*φ ve minFac örneği ondan türetildi (LT-0198..0202). Bu sürüm Mathlib'de exact? ile bulunamadı: ilk Mathlib katkısı adayı.

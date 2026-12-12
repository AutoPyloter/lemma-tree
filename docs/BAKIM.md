# 🧰 Bakım Günlüğü

> Düzenli bakım turlarının kaydı. Her tur: son turdan beri eklenen adayları inceler, gerçekten yeni
> bilgi taşıyanları kütüphaneye taşır, birkaç türetim ekler, iş akışlarının sağlığını denetler.
> Bir sonraki tur, buradaki **son tarihten** sonra eklenen `adaylar/` klasörlerine bakar.

## 2026-12-10

**İncelenen:** `adaylar/` altındaki tüm oturumlar (ilk bakım turu): 48 oturum, 475 aday. Bunlardan
Lean kanıtlı + Mathlib taraması "yok" olup henüz kütüphanede olmayan 152 aday tek tek değerlendirildi.
Yutma yasaları (`x - y = min x (x - y)` gibi), sabit 1/2 ile yapılmış pozitiflik/uç durum biçimleri,
halka özdeşlikleri ve kütüphanedeki lemmaların değişken değiştirilmiş hâlleri alınmadı.

**Terfi (5):**
- LT-0209 `min (x + y) (z + min x y) = min (x + z) (y + min x z)`: iki yan da üç ikili toplamın minimumu.
- LT-0210 `x + (y - z) = (x + max y z) - z`: `add_tsub_assoc_of_le`'nin koşulsuz biçimi.
- LT-0211 `x + (y - z) = max x ((x + y) - z)`: aynı birleşmenin max biçimi.
- LT-0212 `Nat.gcd x y = Nat.gcd (x + y) (max x y)`: LT-0092'nin max karşılığı.
- LT-0213 `x - (y - z) = min x ((x + z) - y)`: `tsub_tsub_assoc`'un koşulsuz biçimi.

**Türetim (2, `elle-turetim`, `rw` ile):**
- LT-0214 `min x (y - z) = x - ((x + z) - y)`: LT-0213'ten.
- LT-0215 `min x (y - (z - x)) = x - (max x z - y)`: LT-0051'den.

**Depo sağlığı:**
- Günlük keşif ve türetme PR'larının CI çalıştırmaları "failure" görünüyor. Neden: PR açıldığı saniyede
  otomasyon tarafından birleştirilip dalı siliniyor; tetiklenen CI çalıştırması hiç iş başlatamadan
  kapanıyor (0 iş). Kütüphaneye dokunan türetme PR'ları kendi işinde `lake build` ile derlendiği için
  bu kırmızılar gerçek bir derleme hatası değil. Ayrıca GITHUB_TOKEN ile yapılan birleştirmeler main'de
  `push` CI'ını tetiklemiyor; main en son 2026-12-10 11:18'de tam CI'dan geçti.
  Önerilen düzeltme (iş akışı dosyası olduğu için Kurucu onayına bırakıldı): `ci.yml`'de
  `paths-ignore`'a `README.md` eklemek ve main'i günde bir kez derleyen bir `schedule` tetikleyicisi.
- `scripts/gunluk.py`: `order_absorption` filtresi eklendi. Bir yanı öbür yanın en dıştaki `max`/`min`
  işleminin doğrudan argümanı olan yasalar (`x * y = max (min x y) (x * y)` gibi; yalnızca bir
  eşitsizliğin kılığı) artık Lean'e gönderilmiyor. Geçmiş 475 adayın 48'i bu tipteydi.
  gcd/lcm yutmaları bölünebilirlik bilgisi taşıdığı için filtreye girmez.

## 2026-12-12

**İncelenen:** 2026-12-10 bakımından sonra eklenen 13 keşif oturumu (`2026-12-10-9` … `2026-12-11-11`),
27 aday; ayrıca 8 türetme turu klasörü. Lean kanıtlı + Mathlib taraması "yok" olan aday yalnızca 5 idi
ve hiçbiri yeni bilgi taşımadığı için **terfi yapılmadı**:
- `2026-12-10-9` #1, #2 (`min x (max y (φ x)) = max (φ x) (min x y)`): `φ x ≤ x` ile dağılma yasasının örneği.
- `2026-12-11` #2 (`gcd x (x - y) = gcd x (x - (x - y))`): `x - (x - y) = min x y` ile LT-0168'in kılığı.
- `2026-12-11` #3 (`(x - y) - y = x - (y * minFac 0)`): `minFac 0 = 2`; doğrusal, omega kanıtlar.
- `2026-12-11` #6 (`minFac x = minFac (x - (x - minFac x))`): `minFac x ≤ x` (x ≥ 1) yutmasının kılığı.

Kalan 22 adayın çoğu `minFac`/`primeCounting` içeriyor ve otomatik kanıtlanamadı (`taranmadı`).

**Türetim (2, `elle-turetim`, `rw` ile):**
- LT-0224 `gcd x (x - y) * gcd x (y - x) = x * gcd x y`: LT-0168 ve LT-0195'ten.
- LT-0225 `gcd x (x - y) * gcd y (y - x) = gcd x y * min x y`: LT-0168'in iki örneğinden.
LT-0168 ve LT-0195 🌱 Tohum'dan 🌿 Dal'a yükseldi.

**Depo sağlığı:**
- Günlük keşif / türetme PR'larındaki kırmızı CI'lar önceki turda açıklanan zararsız durum (PR anında
  birleşip dal silindiği için 0 işli çalıştırma). Keşif, türetme ve zamanlayıcı çalıştırmaları başarılı;
  zamanlayıcı döngüsü işliyor. `ci.yml` önerisi hâlâ Kurucu onayı bekliyor.
- `scripts/gunluk.py`:
  - `order_absorption` artık `A - (A - B)` alt terimlerini `min A B` olarak okuyor; `π x = x - (x - π x)`
    gibi kesik-çıkarma kılıklı yutmalar Lean'e gönderilmiyor (2026-12-11-6'da 8 adayın 2'si).
  - Yeni `kapali_sabit` filtresi: `Nat.minFac 0` gibi değişkensiz birli alt terimler değeri aranan
    sabitlerden biriyse ya da sabit yerine konunca yasa doğrusal/halka sınıfına düşüyorsa aday elenir.
    `gcd (minFac 0) (x * y) = …` gibi gerçek içerik taşıyanlar (2 sabitiyle ebob) korunur.
  - Ek düzeltme (Sourcery bulgusu): `kapali_sabit` artık çalıştırmanın seçtiği sabitleri alıyor; yalnızca
    `[0]` ile aranan oturumda değeri 1 olan kapalı terimli adaylar gereksiz elenmiyor.

## 2026-12-12 (öğleden sonra)

**İncelenen:** sabah bakımından sonra eklenen 5 keşif oturumu (`2026-12-12` … `2026-12-12-5`), 32 aday;
ayrıca 4 türetme turu (`turetme-2026-12-12-0257` … `-1022`). Lean'in kanıtladığı aday yalnızca 3 idi ve
hiçbiri yeni bilgi taşımadığı için **terfi yapılmadı**:
- `2026-12-12` #1 (`gcd x (φ (φ x)) = gcd x (x - φ (φ x))`): `φ (φ x) ≤ x` ile LT-0168'in örneği.
- `2026-12-12` #3 (`φ (φ x) = φ (φ x) - (1 - x)`): `1 - x` yalnızca `x = 0`'da sıfırdan farklı; uç durum.
- `2026-12-12-4` #1 (`minFac (min x (max y (minFac x))) = minFac (max (minFac x) (min x y))`):
  `minFac x ≤ x` ile dağılma yasasının örneği (`2026-12-10-9` #1 ile aynı sınıf).

**Otomatik eklenen:** türetme motoru LT-0226'yı (LT-0067 + LT-0062 + LT-0166) ekledi. Türetme işi
kendi içinde `lake build` çalıştırıyor; ayrıca main üzerinde tam CI elle (workflow_dispatch) başlatıldı.

**Depo sağlığı:**
- Açık PR ve issue yok. Keşif / türetme PR'larındaki kırmızı CI'lar önceki turlarda açıklanan zararsız
  durum (0 işli çalıştırma). `ci.yml` önerisi hâlâ Kurucu onayı bekliyor.
- `scripts/gunluk.py`: `order_absorption` artık `A = A % B` biçimini de eliyor (`A < B ∨ B = 0`
  eşitsizliğinin kılığı; ör. `π x = π x % x`). Bu turdaki 32 adayın 12'si bu biçimdeydi; geçmiş
  534 adayda yalnızca biri Lean'le kanıtlanmıştı ve o da Mathlib'deki `Nat.mod_mod`'du.
  `A = A - B` biçimi (`A = 0 ∨ B = 0`) bilerek filtreye alınmadı, çünkü LT-0089 bu biçimde terfi edilmişti.

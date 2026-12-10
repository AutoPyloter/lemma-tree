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

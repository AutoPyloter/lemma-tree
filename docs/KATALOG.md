# Lemma Kataloğu

> Bu dosya `python scripts/lt.py katalog` ile otomatik üretilir. Elle düzenlemeyin.

**253** lemma (**182** içerik taşıyan, 71 sadeleşen) · **1** katkıcı · en derin nesil: **7** · 🍎 Meyve: **0** · 🌳 Gövde: **8** · 🌿 Dal: **82** · 🌱 Tohum: **163**

Seviyeler: 🌱 Tohum (henüz kullanılmadı) · 🌿 Dal (1–4 lemma kullanıyor) · 🌳 Gövde (5+ lemma kullanıyor) · 🍎 Meyve (Mathlib'e kabul edildi). ⚪ = içerik taşımayan eşitlik: iki yanı aynı basit ifadeye iniyor daha genel bir sonucun keyfi özel durumu ya da yalnızca 0/1 sınır davranışı (`scripts/sadelik.py`). Ayrıntı: [YONETIM.md](../YONETIM.md)

| Alan | Lemma | 🌿 Dal + 🌳 Gövde |
|---|---|---|
| [Nat/Dist](#natdist) | 7 | 5 |
| [Nat/Gcd](#natgcd) | 79 | 36 |
| [Nat/Lcm](#natlcm) | 11 | 2 |
| [Nat/MaxMin](#natmaxmin) | 4 | 1 |
| [Nat/Mod](#natmod) | 20 | 5 |
| [Nat/MulMax](#natmulmax) | 10 | 2 |
| [Nat/MulMaxMin](#natmulmaxmin) | 4 | 1 |
| [Nat/MulMin](#natmulmin) | 11 | 3 |
| [Nat/Parity](#natparity) | 3 | 0 |
| [Nat/Prime](#natprime) | 32 | 9 |
| [Nat/Sum](#natsum) | 5 | 2 |
| [Nat/TSub](#nattsub) | 3 | 0 |
| [Nat/TSubMaxMin](#nattsubmaxmin) | 46 | 19 |
| [Nat/Totient](#nattotient) | 18 | 5 |

## Nat/Dist

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0028](../LemmaTree/Nat/Dist/LT0028.lean) | 🌿 Dal | Mutlak fark için üçgen eşitsizliği | `(x y z : Nat) : (x - z) + (z - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y))` | LT-0021 | LT-0033 | @AutoPyloter |
| [LT-0029](../LemmaTree/Nat/Dist/LT0029.lean) | 🌿 Dal | Mutlak fark sıfırsa sayılar eşittir | `(x y : Nat) : (x - y) + (y - x) = 0 ↔ x = y` | LT-0021 | LT-0071 | @AutoPyloter |
| [LT-0030](../LemmaTree/Nat/Dist/LT0030.lean) ⚪ | 🌿 Dal | Mutlak fark ötelemeyle değişmez | `(x y z : Nat) : ((x + z) - (y + z)) + ((y + z) - (x + z)) = (x - y) + (y - x)` | LT-0021 | LT-0072 | @AutoPyloter |
| [LT-0031](../LemmaTree/Nat/Dist/LT0031.lean) | 🌿 Dal | Mutlak fark büyük sayıyı aşamaz | `(x y : Nat) : (x - y) + (y - x) ≤ max x y` | LT-0021 | LT-0073 | @AutoPyloter |
| [LT-0032](../LemmaTree/Nat/Dist/LT0032.lean) | 🌿 Dal | İki yönlü farkların maksimumu artı minimum = maksimum | `(x y : Nat) : max (x - y) (y - x) + min x y = max x y` | LT-0022 | LT-0121 | @AutoPyloter |
| [LT-0033](../LemmaTree/Nat/Dist/LT0033.lean) | 🌱 Tohum | Dört nokta için üçgen eşitsizliği | `(x y z w : Nat) : (x - w) + (w - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y)) + ((z - w) + (w - z))` | LT-0028 | — | @AutoPyloter |
| [LT-0071](../LemmaTree/Nat/Dist/LT0071.lean) | 🌱 Tohum | Mutlak farkı sıfır olan sayılar her noktaya eşit uzaklıktadır | `(x y z : Nat) : (x - y) + (y - x) = 0 → (x - z) + (z - x) = (y - z) + (z - y)` | LT-0029 | — | @AutoPyloter |

## Nat/Gcd

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0061](../LemmaTree/Nat/Gcd/LT0061.lean) | 🌱 Tohum | EBOB'da çift kayma: gcd(2x, x+y) = gcd(x+y, 2y) | `(x y : Nat) : Nat.gcd (x + x) (x + y) = Nat.gcd (x + y) (y + y)` | — | — | @AutoPyloter |
| [LT-0062](../LemmaTree/Nat/Gcd/LT0062.lean) | 🌳 Gövde | Toplamla EBOB'da çarpanı kaydırma | `(x y z : Nat) : Nat.gcd (x + y) (x * z) = Nat.gcd (x + y) (y * z)` | — | LT-0070, LT-0108, LT-0113, LT-0117, LT-0122, LT-0164, LT-0165, LT-0208, LT-0216, LT-0217, LT-0218, LT-0220, LT-0223, LT-0226, LT-0228, LT-0231, LT-0239, LT-0246, LT-0256 | @AutoPyloter |
| [LT-0063](../LemmaTree/Nat/Gcd/LT0063.lean) | 🌿 Dal | Mutlak fark = iki yönlü kesik farkların EBOB'u | `(x y : Nat) : (x - y) + (y - x) = Nat.gcd (x - y) (y - x)` | — | LT-0072, LT-0096, LT-0110, LT-0242 | @AutoPyloter |
| [LT-0064](../LemmaTree/Nat/Gcd/LT0064.lean) | 🌿 Dal | EBOB sıralamaya bakmaz: gcd(x,y) = gcd(max, min) | `(x y : Nat) : Nat.gcd x y = Nat.gcd (max x y) (min x y)` | — | LT-0119 | @AutoPyloter |
| [LT-0065](../LemmaTree/Nat/Gcd/LT0065.lean) | 🌿 Dal | Minimum çarpımı böler: min = gcd(x·y, min) | `(x y : Nat) : min x y = Nat.gcd (x * y) (min x y)` | — | LT-0081, LT-0139 | @AutoPyloter |
| [LT-0066](../LemmaTree/Nat/Gcd/LT0066.lean) | 🌱 Tohum | Ardışık sayıların aralarında asallığıyla çarpanı atma | `(x y : Nat) : Nat.gcd x (y + 1) = Nat.gcd (x * y) (y + 1)` | — | — | @AutoPyloter |
| [LT-0067](../LemmaTree/Nat/Gcd/LT0067.lean) | 🌳 Gövde | EBOB'da çarpanın içine öteleme | `(x y z : Nat) : Nat.gcd x (y * z) = Nat.gcd x (y * (x + z))` | — | LT-0111, LT-0112, LT-0114, LT-0115, LT-0118, LT-0122, LT-0123, LT-0125, LT-0164, LT-0175, LT-0204, LT-0208, LT-0223, LT-0226, LT-0228, LT-0229, LT-0231, LT-0240, LT-0243, LT-0245, LT-0249, LT-0255, LT-0256 | @AutoPyloter |
| [LT-0068](../LemmaTree/Nat/Gcd/LT0068.lean) | 🌳 Gövde | İç EBOB'u çarpana gömme | `(x y z : Nat) : Nat.gcd x (y * z) = Nat.gcd x (y * Nat.gcd x z)` | — | LT-0111, LT-0112, LT-0113, LT-0117, LT-0118, LT-0119, LT-0120, LT-0125, LT-0164, LT-0165, LT-0217, LT-0218, LT-0220, LT-0229, LT-0237 | @AutoPyloter |
| [LT-0069](../LemmaTree/Nat/Gcd/LT0069.lean) | 🌱 Tohum | Karelerin EBOB'u = EBOB'un karesi | `(x y : Nat) : Nat.gcd (x * x) (y * y) = Nat.gcd x y * Nat.gcd x y` | — | — | @AutoPyloter |
| [LT-0070](../LemmaTree/Nat/Gcd/LT0070.lean) | 🌿 Dal | Toplamla EBOB'da kareleri değiştirme | `(x y : Nat) : Nat.gcd (x + y) (x * x) = Nat.gcd (x + y) (y * y)` | LT-0062 | LT-0108, LT-0165, LT-0237 | @AutoPyloter |
| [LT-0072](../LemmaTree/Nat/Gcd/LT0072.lean) ⚪ | 🌿 Dal | EBOB biçimli mutlak fark ötelemeyle değişmez | `(x y z : Nat) : Nat.gcd ((x + z) - (y + z)) ((y + z) - (x + z)) = Nat.gcd (x - y) (y - x)` | LT-0063, LT-0030 | LT-0073 | @AutoPyloter |
| [LT-0073](../LemmaTree/Nat/Gcd/LT0073.lean) | 🌱 Tohum | Ötelenmiş EBOB biçimli mutlak fark büyük sayıyı aşamaz | `(x y z : Nat) : Nat.gcd ((x + z) - (y + z)) ((y + z) - (x + z)) ≤ max x y` | LT-0072, LT-0031 | — | @AutoPyloter |
| [LT-0076](../LemmaTree/Nat/Gcd/LT0076.lean) ⚪ | 🌱 Tohum | Çarpım ve EBOB ile maksimum | `(x y : Nat) : max x (max y (x * y)) = max (x * y) (Nat.gcd x y)` | — | — | @AutoPyloter |
| [LT-0079](../LemmaTree/Nat/Gcd/LT0079.lean) | 🌱 Tohum | EBOB içine maksimumu gömme | `(x y : Nat) : Nat.gcd x y = Nat.gcd x (Nat.gcd y (max x y))` | — | — | @AutoPyloter |
| [LT-0080](../LemmaTree/Nat/Gcd/LT0080.lean) | 🌿 Dal | Maksimum çarpımı böler: max = gcd(max, x·y) | `(x y : Nat) : max x y = Nat.gcd (max x y) (x * y)` | — | LT-0081, LT-0114 | @AutoPyloter |
| [LT-0081](../LemmaTree/Nat/Gcd/LT0081.lean) | 🌱 Tohum | İki EBOB'un çarpımı = x·y | `(x y : Nat) : Nat.gcd (max x y) (x * y) * Nat.gcd (x * y) (min x y) = x * y` | LT-0065, LT-0080 | — | @AutoPyloter |
| [LT-0092](../LemmaTree/Nat/Gcd/LT0092.lean) | 🌿 Dal | EBOB = gcd(toplam, minimum) | `(x y : Nat) : Nat.gcd x y = Nat.gcd (x + y) (min x y)` | — | LT-0120 | @AutoPyloter |
| [LT-0093](../LemmaTree/Nat/Gcd/LT0093.lean) ⚪ | 🌱 Tohum | Toplam pozitif ⇔ EBOB pozitif | `(x y : Nat) : min 1 (x + y) = min 1 (Nat.gcd x y)` | — | — | @AutoPyloter |
| [LT-0094](../LemmaTree/Nat/Gcd/LT0094.lean) ⚪ | 🌱 Tohum | EBOB'un pozitifliğinde min yerine çarpım | `(x y z : Nat) : min 1 (Nat.gcd x (min y z)) = min 1 (Nat.gcd x (y * z))` | — | — | @AutoPyloter |
| [LT-0095](../LemmaTree/Nat/Gcd/LT0095.lean) | 🌱 Tohum | Bir ile kırpılmış EBOB'da öteleme | `(x y : Nat) : Nat.gcd x (max y 1) = Nat.gcd (x + y) (max y 1)` | — | — | @AutoPyloter |
| [LT-0096](../LemmaTree/Nat/Gcd/LT0096.lean) | 🌿 Dal | İki yönlü farkların maksimumu = EBOB'u | `(x y : Nat) : max (x - y) (y - x) = Nat.gcd (x - y) (y - x)` | LT-0018, LT-0063 | LT-0258 | @AutoPyloter |
| [LT-0108](../LemmaTree/Nat/Gcd/LT0108.lean) | 🌿 Dal | EBOB'de kare yerine çarpım | `(x y : Nat) : Nat.gcd (x + y) (x * x) = Nat.gcd (x + y) (x * y)` | LT-0070, LT-0062 | LT-0113, LT-0115, LT-0176 | @AutoPyloter |
| [LT-0110](../LemmaTree/Nat/Gcd/LT0110.lean) | 🌱 Tohum | Max eksi min, iki kesik farkın EBOB'u | `(x y : Nat) : max x y - min x y = Nat.gcd (x - y) (y - x)` | LT-0021, LT-0063 | — | @AutoPyloter |
| [LT-0111](../LemmaTree/Nat/Gcd/LT0111.lean) ⚪ | 🌿 Dal | Üç lemmalık zincirle EBOB | `(x y : Nat) : Nat.gcd x (y * (x + (x + y))) = Nat.gcd x (y * Nat.gcd x y)` | LT-0067, LT-0068 | LT-0124 | @AutoPyloter |
| [LT-0112](../LemmaTree/Nat/Gcd/LT0112.lean) ⚪ | 🌿 Dal | LT-0111'in genellemesi: çarpan serbest | `(x y z : Nat) : Nat.gcd x (z * (x + (x + y))) = Nat.gcd x (z * Nat.gcd x y)` | LT-0067, LT-0068 | LT-0118, LT-0119, LT-0120 | @AutoPyloter |
| [LT-0113](../LemmaTree/Nat/Gcd/LT0113.lean) ⚪ | 🌿 Dal | Toplamla EBOB'da çapraz simetri | `(x y : Nat) : Nat.gcd (x + y) (x * Nat.gcd (x + y) y) = Nat.gcd (x + y) (y * Nat.gcd (x + y) x)` | LT-0068, LT-0108, LT-0062 | LT-0164 | @AutoPyloter |
| [LT-0114](../LemmaTree/Nat/Gcd/LT0114.lean) ⚪ | 🌿 Dal | Toplam eksi min, bir EBOB olarak | `(x y : Nat) : (x + y) - min x y = Nat.gcd (max x y) (x * (max x y + y))` | LT-0019, LT-0080, LT-0067 | LT-0121 | @AutoPyloter |
| [LT-0115](../LemmaTree/Nat/Gcd/LT0115.lean) | 🌿 Dal | Toplamla EBOB'da iç toplamı değiştirme | `(x y : Nat) : Nat.gcd (x + y) (x * (x + y + x)) = Nat.gcd (x + y) (x * (x + y + y))` | LT-0067, LT-0108 | LT-0122 | @AutoPyloter |
| [LT-0117](../LemmaTree/Nat/Gcd/LT0117.lean) ⚪ | 🌱 Tohum | Toplamla EBOB'da çarpanı değiştirme | `(x y : Nat) : Nat.gcd (x + y) (x * Nat.gcd (x + y) x) = Nat.gcd (x + y) (y * Nat.gcd (x + y) x)` | LT-0068, LT-0062 | — | @AutoPyloter |
| [LT-0118](../LemmaTree/Nat/Gcd/LT0118.lean) ⚪ | 🌿 Dal | EBOB'da 3x + y kaydırması | `(x y z : Nat) : Nat.gcd x (z * Nat.gcd x y) = Nat.gcd x (z * (x + (x + (x + y))))` | LT-0068, LT-0067, LT-0112 | LT-0124 | @AutoPyloter |
| [LT-0119](../LemmaTree/Nat/Gcd/LT0119.lean) ⚪ | 🌿 Dal | Max ve min'in EBOB'u, çarpım kaydırmasıyla | `(x y z : Nat) : Nat.gcd (max z (x * y)) (min z (x * y)) = Nat.gcd z (x * (z + (z + y)))` | LT-0064, LT-0068, LT-0112 | LT-0124, LT-0125 | @AutoPyloter |
| [LT-0120](../LemmaTree/Nat/Gcd/LT0120.lean) ⚪ | 🌱 Tohum | Toplam ve min'in EBOB'u, çarpım kaydırmasıyla | `(x y z : Nat) : Nat.gcd (z + x * y) (min z (x * y)) = Nat.gcd z (x * (z + (z + y)))` | LT-0092, LT-0068, LT-0112 | — | @AutoPyloter |
| [LT-0121](../LemmaTree/Nat/Gcd/LT0121.lean) ⚪ | 🌱 Tohum | Mutlak fark artı min, bir EBOB olarak | `(x y : Nat) : max (x - y) (y - x) + min x y = Nat.gcd (max x y) (x * (max x y + y))` | LT-0032, LT-0019, LT-0114 | — | @AutoPyloter |
| [LT-0122](../LemmaTree/Nat/Gcd/LT0122.lean) ⚪ | 🌿 Dal | Toplamla EBOB'da xy yerine x(x + 2y) | `(x y : Nat) : Nat.gcd (x + y) (y * x) = Nat.gcd (x + y) (x * (x + y + y))` | LT-0062, LT-0067, LT-0115 | LT-0123, LT-0175, LT-0206, LT-0216 | @AutoPyloter |
| [LT-0123](../LemmaTree/Nat/Gcd/LT0123.lean) ⚪ | 🌱 Tohum | Toplamla EBOB'da xy yerine y(2x + y) | `(x y : Nat) : Nat.gcd (x + y) (x * y) = Nat.gcd (x + y) (y * (x + y + x))` | LT-0067, LT-0122 | — | @AutoPyloter |
| [LT-0124](../LemmaTree/Nat/Gcd/LT0124.lean) ⚪ | 🌱 Tohum | 3x + y kaydırması ile max-min EBOB'u | `(x y : Nat) : Nat.gcd x (y * (x + (x + (x + y)))) = Nat.gcd (max x (y * y)) (min x (y * y))` | LT-0118, LT-0111, LT-0119 | — | @AutoPyloter |
| [LT-0125](../LemmaTree/Nat/Gcd/LT0125.lean) ⚪ | 🌱 Tohum | İç EBOB ile max-min EBOB'u | `(x y : Nat) : Nat.gcd x (y * Nat.gcd x (x + y)) = Nat.gcd (max x (y * y)) (min x (y * y))` | LT-0068, LT-0067, LT-0119 | — | @AutoPyloter |
| [LT-0164](../LemmaTree/Nat/Gcd/LT0164.lean) | 🌿 Dal | Türetilmiş: LT-0067 + LT-0062 + LT-0068 + LT-0113 | `(x y : Nat) : (Nat.gcd (x + y) (y * ((x + y) + y))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))` | LT-0067, LT-0062, LT-0068, LT-0113 | LT-0204, LT-0243, LT-0248 | @AutoPyloter |
| [LT-0165](../LemmaTree/Nat/Gcd/LT0165.lean) | 🌿 Dal | Türetilmiş: LT-0062 + LT-0070 + LT-0068 | `(x y : Nat) : (Nat.gcd (x + y) (y * x)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))` | LT-0062, LT-0070, LT-0068 | LT-0206, LT-0249 | @AutoPyloter |
| [LT-0166](../LemmaTree/Nat/Gcd/LT0166.lean) | 🌳 Gövde | ebob(x, yz) = ebob(x, y·(z mod x)) | `(x y z : Nat) : Nat.gcd x (y * z) = Nat.gcd x (y * (z % x))` | — | LT-0175, LT-0176, LT-0204, LT-0218, LT-0223, LT-0226, LT-0246 | @AutoPyloter |
| [LT-0167](../LemmaTree/Nat/Gcd/LT0167.lean) | 🌱 Tohum | ebob(x, y) = ebob(x, y mod xz) | `(x y z : Nat) : Nat.gcd x y = Nat.gcd x (y % (x * z))` | — | — | @AutoPyloter |
| [LT-0168](../LemmaTree/Nat/Gcd/LT0168.lean) | 🌿 Dal | ebob(x, x − y) = ebob(x, min x y) | `(x y : Nat) : Nat.gcd x (x - y) = Nat.gcd x (min x y)` | — | LT-0224, LT-0225, LT-0261, LT-0262 | @AutoPyloter |
| [LT-0175](../LemmaTree/Nat/Gcd/LT0175.lean) ⚪ | 🌱 Tohum | Toplamla EBOB'da kalanlarla çapraz simetri | `(x y : Nat) : Nat.gcd (x + y) (x * (y % (x + y))) = Nat.gcd (x + y) (y * (x % (x + y)))` | LT-0166, LT-0067, LT-0122 | — | @AutoPyloter |
| [LT-0176](../LemmaTree/Nat/Gcd/LT0176.lean) | 🌿 Dal | Toplamla EBOB'da xy yerine x·(x mod (x+y)) | `(x y : Nat) : Nat.gcd (x + y) (x * y) = Nat.gcd (x + y) (x * (x % (x + y)))` | LT-0108, LT-0166 | LT-0217, LT-0231, LT-0239 | @AutoPyloter |
| [LT-0177](../LemmaTree/Nat/Gcd/LT0177.lean) | 🌱 Tohum | Öklid adımı: ebob(x, x−y) = ebob(x, min(y, x−y)) | `(x y : Nat) : Nat.gcd x (x - y) = Nat.gcd x (min y (x - y))` | — | — | @AutoPyloter |
| [LT-0178](../LemmaTree/Nat/Gcd/LT0178.lean) | 🌿 Dal | ebob(x, x mod y) = ebob(x, max(x,y) mod y) | `(x y : Nat) : Nat.gcd x (x % y) = Nat.gcd x (max x y % y)` | — | LT-0252 | @AutoPyloter |
| [LT-0192](../LemmaTree/Nat/Gcd/LT0192.lean) | 🌱 Tohum | ebob(x, y) = ebob(x, max(y, x−y)) | `(x y : Nat) : Nat.gcd x y = Nat.gcd x (max y (x - y))` | — | — | @AutoPyloter |
| [LT-0195](../LemmaTree/Nat/Gcd/LT0195.lean) | 🌿 Dal | Öklid adımı: ebob(x, max x y) = ebob(x, y − x) | `(x y : Nat) : Nat.gcd x (max x y) = Nat.gcd x (y - x)` | — | LT-0224, LT-0261 | @AutoPyloter |
| [LT-0204](../LemmaTree/Nat/Gcd/LT0204.lean) | 🌿 Dal | Türetilmiş: LT-0164 + LT-0067 + LT-0166 | `(x y : Nat) : (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x))) = (Nat.gcd (x + y) (y * (y % (x + y))))` | LT-0164, LT-0067, LT-0166 | LT-0229 | @AutoPyloter |
| [LT-0206](../LemmaTree/Nat/Gcd/LT0206.lean) | 🌱 Tohum | Türetilmiş: LT-0122 + LT-0165 | `(x y : Nat) : (Nat.gcd (x + y) (x * ((x + y) + y))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))` | LT-0122, LT-0165 | — | @AutoPyloter |
| [LT-0208](../LemmaTree/Nat/Gcd/LT0208.lean) | 🌱 Tohum | Türetilmiş: LT-0062 + LT-0067 | `(x y : Nat) : (Nat.gcd (x + y) (y * x)) = (Nat.gcd (x + y) (x * ((x + y) + x)))` | LT-0062, LT-0067 | — | @AutoPyloter |
| [LT-0212](../LemmaTree/Nat/Gcd/LT0212.lean) | 🌱 Tohum | EBOB, toplam ve büyük olanla korunur | `(x y : Nat) : Nat.gcd x y = Nat.gcd (x + y) (max x y)` | — | — | @AutoPyloter |
| [LT-0216](../LemmaTree/Nat/Gcd/LT0216.lean) | 🌱 Tohum | Türetilmiş: LT-0062 + LT-0122 | `(x y : Nat) : (Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (x * ((x + y) + y)))` | LT-0062, LT-0122 | — | @AutoPyloter |
| [LT-0217](../LemmaTree/Nat/Gcd/LT0217.lean) | 🌱 Tohum | Türetilmiş: LT-0068 + LT-0062 + LT-0176 | `(x y : Nat) : (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y))) = (Nat.gcd (x + y) (x * (x % (x + y))))` | LT-0068, LT-0062, LT-0176 | — | @AutoPyloter |
| [LT-0218](../LemmaTree/Nat/Gcd/LT0218.lean) | 🌱 Tohum | Türetilmiş: LT-0068 + LT-0062 + LT-0166 | `(x y z : Nat) : (Nat.gcd (x + y) (x * (Nat.gcd (x + y) z))) = (Nat.gcd (x + y) (y * (z % (x + y))))` | LT-0068, LT-0062, LT-0166 | — | @AutoPyloter |
| [LT-0220](../LemmaTree/Nat/Gcd/LT0220.lean) | 🌿 Dal | Türetilmiş: LT-0062 + LT-0068 | `(x y z : Nat) : (Nat.gcd (x + y) (x * z)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) z)))` | LT-0062, LT-0068 | LT-0240, LT-0245 | @AutoPyloter |
| [LT-0223](../LemmaTree/Nat/Gcd/LT0223.lean) | 🌱 Tohum | Türetilmiş: LT-0067 + LT-0062 + LT-0166 | `(x y : Nat) : (Nat.gcd (x + y) (x * ((x + y) + y))) = (Nat.gcd (x + y) (y * (y % (x + y))))` | LT-0067, LT-0062, LT-0166 | — | @AutoPyloter |
| [LT-0224](../LemmaTree/Nat/Gcd/LT0224.lean) | 🌿 Dal | İki yönlü kesik farkın ebob çarpımı | `(x y : Nat) : Nat.gcd x (x - y) * Nat.gcd x (y - x) = x * Nat.gcd x y` | LT-0168, LT-0195 | LT-0261 | @AutoPyloter |
| [LT-0225](../LemmaTree/Nat/Gcd/LT0225.lean) | 🌿 Dal | Karşılıklı kesik farkların ebob çarpımı | `(x y : Nat) : Nat.gcd x (x - y) * Nat.gcd y (y - x) = Nat.gcd x y * min x y` | LT-0168 | LT-0262, LT-0263 | @AutoPyloter |
| [LT-0226](../LemmaTree/Nat/Gcd/LT0226.lean) | 🌿 Dal | Türetilmiş: LT-0067 + LT-0062 + LT-0166 | `(x y z : Nat) : (Nat.gcd (x + y) (y * ((x + y) + z))) = (Nat.gcd (x + y) (x * (z % (x + y))))` | LT-0067, LT-0062, LT-0166 | LT-0259 | @AutoPyloter |
| [LT-0228](../LemmaTree/Nat/Gcd/LT0228.lean) | 🌱 Tohum | Türetilmiş: LT-0062 + LT-0067 | `(x y : Nat) : (Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (y * ((x + y) + x)))` | LT-0062, LT-0067 | — | @AutoPyloter |
| [LT-0229](../LemmaTree/Nat/Gcd/LT0229.lean) | 🌿 Dal | Türetilmiş: LT-0067 + LT-0068 + LT-0204 | `(x y : Nat) : (Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (y % (x + y))))` | LT-0067, LT-0068, LT-0204 | LT-0259 | @AutoPyloter |
| [LT-0231](../LemmaTree/Nat/Gcd/LT0231.lean) | 🌱 Tohum | Türetilmiş: LT-0067 + LT-0062 + LT-0176 | `(x y : Nat) : (Nat.gcd (x + y) (y * ((x + y) + y))) = (Nat.gcd (x + y) (x * (x % (x + y))))` | LT-0067, LT-0062, LT-0176 | — | @AutoPyloter |
| [LT-0237](../LemmaTree/Nat/Gcd/LT0237.lean) | 🌱 Tohum | Türetilmiş: LT-0070 + LT-0068 | `(x y : Nat) : (Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (x * (Nat.gcd (x + y) x)))` | LT-0070, LT-0068 | — | @AutoPyloter |
| [LT-0239](../LemmaTree/Nat/Gcd/LT0239.lean) | 🌱 Tohum | Türetilmiş: LT-0062 + LT-0176 | `(x y : Nat) : (Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (x * (x % (x + y))))` | LT-0062, LT-0176 | — | @AutoPyloter |
| [LT-0240](../LemmaTree/Nat/Gcd/LT0240.lean) | 🌿 Dal | Türetilmiş: LT-0067 + LT-0220 | `(x y : Nat) : (Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))` | LT-0067, LT-0220 | LT-0248 | @AutoPyloter |
| [LT-0243](../LemmaTree/Nat/Gcd/LT0243.lean) | 🌱 Tohum | Türetilmiş: LT-0067 + LT-0164 | `(x y : Nat) : (Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))` | LT-0067, LT-0164 | — | @AutoPyloter |
| [LT-0245](../LemmaTree/Nat/Gcd/LT0245.lean) | 🌱 Tohum | Türetilmiş: LT-0067 + LT-0220 | `(x y z : Nat) : (Nat.gcd (x + y) (x * ((x + y) + z))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) z)))` | LT-0067, LT-0220 | — | @AutoPyloter |
| [LT-0246](../LemmaTree/Nat/Gcd/LT0246.lean) | 🌱 Tohum | Türetilmiş: LT-0062 + LT-0166 | `(x y z : Nat) : (Nat.gcd (x + y) (y * z)) = (Nat.gcd (x + y) (x * (z % (x + y))))` | LT-0062, LT-0166 | — | @AutoPyloter |
| [LT-0248](../LemmaTree/Nat/Gcd/LT0248.lean) | 🌿 Dal | Türetilmiş: LT-0240 + LT-0164 | `(x y : Nat) : (Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * ((x + y) + y)))` | LT-0240, LT-0164 | LT-0255 | @AutoPyloter |
| [LT-0249](../LemmaTree/Nat/Gcd/LT0249.lean) | 🌱 Tohum | Türetilmiş: LT-0067 + LT-0165 | `(x y : Nat) : (Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))` | LT-0067, LT-0165 | — | @AutoPyloter |
| [LT-0252](../LemmaTree/Nat/Gcd/LT0252.lean) | 🌱 Tohum | ebob(x, x mod y) = ebob(x, x mod min(x,y)) | `(x y : Nat) : Nat.gcd x (x % y) = Nat.gcd x (x % min x y)` | LT-0178, LT-0251 | — | @AutoPyloter |
| [LT-0255](../LemmaTree/Nat/Gcd/LT0255.lean) | 🌱 Tohum | Türetilmiş: LT-0067 + LT-0248 | `(x y : Nat) : (Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (y * ((x + y) + y)))` | LT-0067, LT-0248 | — | @AutoPyloter |
| [LT-0256](../LemmaTree/Nat/Gcd/LT0256.lean) | 🌱 Tohum | Türetilmiş: LT-0062 + LT-0067 | `(x y z : Nat) : (Nat.gcd (x + y) (y * z)) = (Nat.gcd (x + y) (x * ((x + y) + z)))` | LT-0062, LT-0067 | — | @AutoPyloter |
| [LT-0258](../LemmaTree/Nat/Gcd/LT0258.lean) | 🌱 Tohum | Türetilmiş: LT-0007 + LT-0096 | `(x y : Nat) : ((max y ((x - y) + x)) - x) = (Nat.gcd (x - y) (y - x))` | LT-0007, LT-0096 | — | @AutoPyloter |
| [LT-0259](../LemmaTree/Nat/Gcd/LT0259.lean) | 🌱 Tohum | Türetilmiş: LT-0226 + LT-0229 | `(x y : Nat) : (Nat.gcd (x + y) (x * (x % (x + y)))) = (Nat.gcd (x + y) (y * (y % (x + y))))` | LT-0226, LT-0229 | — | @AutoPyloter |
| [LT-0261](../LemmaTree/Nat/Gcd/LT0261.lean) | 🌱 Tohum | ebob(x, min(x,y)) · ebob(x, max(x,y)) = x · ebob(x,y) | `(x y : Nat) : Nat.gcd x (min x y) * Nat.gcd x (max x y) = x * Nat.gcd x y` | LT-0168, LT-0195, LT-0224 | — | @AutoPyloter |
| [LT-0262](../LemmaTree/Nat/Gcd/LT0262.lean) | 🌿 Dal | ebob(x, min(x,y)) · ebob(y, min(x,y)) = ebob(x,y) · min(x,y) | `(x y : Nat) : Nat.gcd x (min x y) * Nat.gcd y (min x y) = Nat.gcd x y * min x y` | LT-0168, LT-0225 | LT-0263 | @AutoPyloter |
| [LT-0263](../LemmaTree/Nat/Gcd/LT0263.lean) | 🌱 Tohum | Türetilmiş: LT-0225 + LT-0262 | `(x y : Nat) : ((Nat.gcd x (x - y)) * (Nat.gcd y (y - x))) = ((Nat.gcd x (min x y)) * (Nat.gcd y (min x y)))` | LT-0225, LT-0262 | — | @AutoPyloter |

## Nat/Lcm

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0126](../LemmaTree/Nat/Lcm/LT0126.lean) | 🌿 Dal | Min, EKOK'un böleni | `(x y : Nat) : min x y = Nat.gcd (min x y) (Nat.lcm x y)` | — | LT-0138, LT-0139 | @AutoPyloter |
| [LT-0127](../LemmaTree/Nat/Lcm/LT0127.lean) | 🌿 Dal | EBOB, min'in böleni | `(x y : Nat) : min x y = Nat.lcm (min x y) (Nat.gcd x y)` | — | LT-0138 | @AutoPyloter |
| [LT-0138](../LemmaTree/Nat/Lcm/LT0138.lean) ⚪ | 🌱 Tohum | Min ile EBOB/EKOK yer değiştirmesi | `(x y : Nat) : Nat.gcd (min x y) (Nat.lcm x y) = Nat.lcm (min x y) (Nat.gcd x y)` | LT-0126, LT-0127 | — | @AutoPyloter |
| [LT-0139](../LemmaTree/Nat/Lcm/LT0139.lean) ⚪ | 🌱 Tohum | Çarpım ile EKOK, min'e karşı aynı EBOB'u verir | `(x y : Nat) : Nat.gcd (x * y) (min x y) = Nat.gcd (min x y) (Nat.lcm x y)` | LT-0065, LT-0126 | — | @AutoPyloter |
| [LT-0161](../LemmaTree/Nat/Lcm/LT0161.lean) | 🌱 Tohum | EBOB'da min yerine EKOK | `(x y : Nat) : Nat.gcd x (min x y) = Nat.gcd x (Nat.lcm y (min x y))` | — | — | @AutoPyloter |
| [LT-0162](../LemmaTree/Nat/Lcm/LT0162.lean) | 🌱 Tohum | EKOK'ta min yerine EBOB | `(x y : Nat) : Nat.lcm x (min x y) = Nat.lcm x (Nat.gcd y (min x y))` | — | — | @AutoPyloter |
| [LT-0163](../LemmaTree/Nat/Lcm/LT0163.lean) ⚪ | 🌱 Tohum | min(x, ekok) = ekok(x, min(y, ebob)) | `(x y : Nat) : min x (Nat.lcm x y) = Nat.lcm x (min y (Nat.gcd x y))` | — | — | @AutoPyloter |
| [LT-0172](../LemmaTree/Nat/Lcm/LT0172.lean) | 🌱 Tohum | x mod y = (x mod ekok(y, z)) mod y | `(x y z : Nat) : x % y = (x % Nat.lcm y z) % y` | — | — | @AutoPyloter |
| [LT-0173](../LemmaTree/Nat/Lcm/LT0173.lean) | 🌱 Tohum | x mod y, ekok(y, z)'ye göre değişmez | `(x y z : Nat) : x % y = (x % y) % Nat.lcm y z` | — | — | @AutoPyloter |
| [LT-0190](../LemmaTree/Nat/Lcm/LT0190.lean) | 🌱 Tohum | EBOB, max'ın böleni | `(x y : Nat) : max x y = Nat.lcm (max x y) (Nat.gcd x y)` | — | — | @AutoPyloter |
| [LT-0191](../LemmaTree/Nat/Lcm/LT0191.lean) | 🌱 Tohum | Max, EKOK'un böleni | `(x y : Nat) : max x y = Nat.gcd (max x y) (Nat.lcm x y)` | — | — | @AutoPyloter |

## Nat/MaxMin

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0014](../LemmaTree/Nat/MaxMin/LT0014.lean) | 🌿 Dal | Kıstırma (clamp) — sıra değişimi | `(x y z : Nat) : max x (min y (x + z)) = min (max x y) (x + z)` | — | LT-0059 | @AutoPyloter |
| [LT-0090](../LemmaTree/Nat/MaxMin/LT0090.lean) ⚪ | 🌱 Tohum | Bir ile kırpılmış maksimum | `(x y : Nat) : max x (min y 1) = min (x + y) (max x 1)` | — | — | @AutoPyloter |
| [LT-0091](../LemmaTree/Nat/MaxMin/LT0091.lean) ⚪ | 🌱 Tohum | Bir'den büyük kısmı ayırma | `(x y : Nat) : max 1 (x + min x y) = min x y + max x 1` | — | — | @AutoPyloter |
| [LT-0209](../LemmaTree/Nat/MaxMin/LT0209.lean) | 🌱 Tohum | İkili toplamların minimumu: y ile z'nin yer değiştirmesi | `(x y z : Nat) : min (x + y) (z + min x y) = min (x + z) (y + min x z)` | — | — | @AutoPyloter |

## Nat/Mod

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0130](../LemmaTree/Nat/Mod/LT0130.lean) | 🌱 Tohum | Mod'da y kaydırması (y = 0 dahil) | `(x y : Nat) : x % max y 1 = (x + y) % max y 1` | — | — | @AutoPyloter |
| [LT-0131](../LemmaTree/Nat/Mod/LT0131.lean) | 🌱 Tohum | Kalanın kalanı, ilk bölene göre değişmez | `(x y z : Nat) : (x % y) % z = ((x % y) % z) % y` | — | — | @AutoPyloter |
| [LT-0132](../LemmaTree/Nat/Mod/LT0132.lean) ⚪ | 🌱 Tohum | Kalan ile max'ın toplamı | `(x y : Nat) : max 1 (x + x % y) = x % y + max x 1` | — | — | @AutoPyloter |
| [LT-0133](../LemmaTree/Nat/Mod/LT0133.lean) ⚪ | 🌱 Tohum | Kendinden büyük bölenle kalan | `(x y : Nat) : x % (x + y) = x % max 1 (x + y)` | — | — | @AutoPyloter |
| [LT-0134](../LemmaTree/Nat/Mod/LT0134.lean) ⚪ | 🌱 Tohum | 0 ya da 1'e göre kalanda çarpım | `(x y z : Nat) : x * (y % min z 1) = (x * y) % min z 1` | — | — | @AutoPyloter |
| [LT-0135](../LemmaTree/Nat/Mod/LT0135.lean) ⚪ | 🌱 Tohum | x'in kendi katına göre kalanı | `(x y : Nat) : x % (x * y) = x * min x (1 % y)` | — | — | @AutoPyloter |
| [LT-0136](../LemmaTree/Nat/Mod/LT0136.lean) ⚪ | 🌿 Dal | Kalan böleninden küçüktür (karelerle) | `(x y : Nat) : min x (y % x) = min (x * x) (y % x)` | — | LT-0160 | @AutoPyloter |
| [LT-0137](../LemmaTree/Nat/Mod/LT0137.lean) ⚪ | 🌿 Dal | Kalanın min'i, 0/1 çarpanıyla | `(x y : Nat) : min x (y % x) = min x 1 * (y % x)` | — | LT-0160 | @AutoPyloter |
| [LT-0153](../LemmaTree/Nat/Mod/LT0153.lean) ⚪ | 🌱 Tohum | Kesik farkın kalanı, bölenden çıkarılınca | `(x y z : Nat) : ((x - y) % z) - z = ((x % z) - y) - z` | — | — | @AutoPyloter |
| [LT-0154](../LemmaTree/Nat/Mod/LT0154.lean) ⚪ | 🌱 Tohum | Kalandan böleni çıkarmak | `(x y z : Nat) : ((x % y) - y) % z = ((x % y) % z) - y` | — | — | @AutoPyloter |
| [LT-0155](../LemmaTree/Nat/Mod/LT0155.lean) | 🌱 Tohum | x ve y, farklarına göre aynı kalanı verir | `(x y : Nat) : x - (x % (x - y)) = x - (y % (x - y))` | — | — | @AutoPyloter |
| [LT-0156](../LemmaTree/Nat/Mod/LT0156.lean) ⚪ | 🌱 Tohum | Kalan, bölüm en az 1 iken farkı aşmaz | `(x y : Nat) : x % (1 - (y - x)) = (x % y) - (x - y)` | — | — | @AutoPyloter |
| [LT-0157](../LemmaTree/Nat/Mod/LT0157.lean) | 🌱 Tohum | Çapraz kalanlar: (x mod y) mod (y mod x) | `(x y : Nat) : (x % y) % (y % x) = (x % (y % x)) % y` | — | — | @AutoPyloter |
| [LT-0158](../LemmaTree/Nat/Mod/LT0158.lean) | 🌱 Tohum | x mod (x mod y), hem x'ten hem y'den küçük | `(x y : Nat) : (x % (x % y)) % x = (x % (x % y)) % y` | — | — | @AutoPyloter |
| [LT-0160](../LemmaTree/Nat/Mod/LT0160.lean) ⚪ | 🌱 Tohum | min(x², y mod x) = min(x,1)·(y mod x) | `(x y : Nat) : min (x * x) (y % x) = min x 1 * (y % x)` | LT-0136, LT-0137 | — | @AutoPyloter |
| [LT-0179](../LemmaTree/Nat/Mod/LT0179.lean) | 🌿 Dal | x mod max(x,y) = x mod ebob(y, max(x,y)) | `(x y : Nat) : x % max x y = x % Nat.gcd y (max x y)` | — | LT-0253 | @AutoPyloter |
| [LT-0196](../LemmaTree/Nat/Mod/LT0196.lean) | 🌱 Tohum | x ve y, farklarına göre aynı kalanı verir (max 1 ile) | `(x y : Nat) : x % max 1 (x - y) = y % max 1 (x - y)` | — | — | @AutoPyloter |
| [LT-0250](../LemmaTree/Nat/Mod/LT0250.lean) | 🌿 Dal | x mod max(x,y) = min(x,y) mod y | `(x y : Nat) : x % max x y = min x y % y` | — | LT-0253 | @AutoPyloter |
| [LT-0251](../LemmaTree/Nat/Mod/LT0251.lean) | 🌿 Dal | x mod min(x,y) = max(x,y) mod y | `(x y : Nat) : x % min x y = max x y % y` | — | LT-0252 | @AutoPyloter |
| [LT-0253](../LemmaTree/Nat/Mod/LT0253.lean) | 🌱 Tohum | min(x,y) mod y = x mod ebob(y, max(x,y)) | `(x y : Nat) : min x y % y = x % Nat.gcd y (max x y)` | LT-0250, LT-0179 | — | @AutoPyloter |

## Nat/MulMax

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0034](../LemmaTree/Nat/MulMax/LT0034.lean) ⚪ | 🌱 Tohum | Toplamla çarpımın maksimumu | `(x y : Nat) : max x (y * (x + y)) = (x + y) * max y 1` | — | — | @AutoPyloter |
| [LT-0035](../LemmaTree/Nat/MulMax/LT0035.lean) ⚪ | 🌱 Tohum | Maksimumla çarpımın maksimumu | `(x y : Nat) : max x (y * max x y) = max x y * max y 1` | — | — | @AutoPyloter |
| [LT-0036](../LemmaTree/Nat/MulMax/LT0036.lean) ⚪ | 🌿 Dal | Toplananı maksimumdan dışarı alma (çarpımlı) | `(x y : Nat) : max x (y + (x * y)) = y + max x (x * y)` | — | LT-0088 | @AutoPyloter |
| [LT-0037](../LemmaTree/Nat/MulMax/LT0037.lean) ⚪ | 🌱 Tohum | İki ile kırpılmış çarpım | `(x y : Nat) : x * max y (1 + 1) = max (x + x) (x * y)` | — | — | @AutoPyloter |
| [LT-0042](../LemmaTree/Nat/MulMax/LT0042.lean) | 🌱 Tohum | Çapraz simetri (max): x·max(y, yz) = y·max(x, xz) | `(x y z : Nat) : x * max y (y * z) = y * max x (x * z)` | — | — | @AutoPyloter |
| [LT-0045](../LemmaTree/Nat/MulMax/LT0045.lean) | 🌱 Tohum | Karelerin maksimumu = maksimumun karesi | `(x y : Nat) : max (x * x) (y * y) = max x y * max x y` | LT-0019, LT-0040 | — | @AutoPyloter |
| [LT-0077](../LemmaTree/Nat/MulMax/LT0077.lean) ⚪ | 🌿 Dal | Çarpımın maksimumu: max(x, xy) = x·max(y,1) | `(x y : Nat) : max x (x * y) = x * max y 1` | — | LT-0088 | @AutoPyloter |
| [LT-0078](../LemmaTree/Nat/MulMax/LT0078.lean) ⚪ | 🌱 Tohum | Kare ile bir'in maksimumu | `(x : Nat) : max 1 (x * x) = max x 1 * max x 1` | — | — | @AutoPyloter |
| [LT-0088](../LemmaTree/Nat/MulMax/LT0088.lean) ⚪ | 🌱 Tohum | Toplamlı çarpımın maksimumu, kapalı biçim | `(x y : Nat) : max x (y + x * y) = y + x * max y 1` | LT-0036, LT-0077 | — | @AutoPyloter |
| [LT-0100](../LemmaTree/Nat/MulMax/LT0100.lean) | 🌱 Tohum | x·(x−y) = (x−y)·max(x,y) | `(x y : Nat) : x * (x - y) = (x - y) * max x y` | — | — | @AutoPyloter |

## Nat/MulMaxMin

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0046](../LemmaTree/Nat/MulMaxMin/LT0046.lean) ⚪ | 🌱 Tohum | Kırpmada toplam yerine maksimum | `(x y z : Nat) : min x (x * (y + z)) = min x (x * max y z)` | — | — | @AutoPyloter |
| [LT-0047](../LemmaTree/Nat/MulMaxMin/LT0047.lean) ⚪ | 🌱 Tohum | Kırpılmış toplam = kırpılmış maksimum | `(x y z : Nat) : min x (y + (x * z)) = min x (max y (x * z))` | — | — | @AutoPyloter |
| [LT-0048](../LemmaTree/Nat/MulMaxMin/LT0048.lean) | 🌱 Tohum | Kare ile kıstırma | `(x y : Nat) : max x (min y (x * x)) = min (x * x) (max x y)` | — | — | @AutoPyloter |
| [LT-0049](../LemmaTree/Nat/MulMaxMin/LT0049.lean) ⚪ | 🌿 Dal | Kırpmada çarpanı maksimumla büyütme | `(x y z : Nat) : min x (x * y) = min x (y * max x z)` | — | LT-0116 | @AutoPyloter |

## Nat/MulMin

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0023](../LemmaTree/Nat/MulMin/LT0023.lean) ⚪ | 🌱 Tohum | Çapraz simetri: x·min(y, yz) = y·min(x, xz) | `(x y z : Nat) : x * min y (y * z) = y * min x (x * z)` | — | — | @AutoPyloter |
| [LT-0024](../LemmaTree/Nat/MulMin/LT0024.lean) ⚪ | 🌿 Dal | x ile kırpılınca min(y,z) yerine y·z | `(x y z : Nat) : min x (x * min y z) = min x (x * (y * z))` | — | LT-0116 | @AutoPyloter |
| [LT-0025](../LemmaTree/Nat/MulMin/LT0025.lean) | 🌱 Tohum | Çift kırpmada çarpanı değiştirme | `(x y z : Nat) : min x (min y (x * z)) = min x (min y (y * z))` | — | — | @AutoPyloter |
| [LT-0027](../LemmaTree/Nat/MulMin/LT0027.lean) ⚪ | 🌿 Dal | Çarpımla kırpılan farkı dışarı alma | `(x y z : Nat) : min (x - y) (x * z) = min x (x * z) - y` | — | LT-0109 | @AutoPyloter |
| [LT-0038](../LemmaTree/Nat/MulMin/LT0038.lean) | 🌱 Tohum | Çarpanın sıfır-bir anahtarı | `(x y z : Nat) : min x (min y (x * z)) = min x y * min z 1` | — | — | @AutoPyloter |
| [LT-0039](../LemmaTree/Nat/MulMin/LT0039.lean) ⚪ | 🌱 Tohum | Toplam, x sıfır değilse korunur | `(x y : Nat) : x + min y (x * y) = (x + y) * min x 1` | — | — | @AutoPyloter |
| [LT-0040](../LemmaTree/Nat/MulMin/LT0040.lean) | 🌿 Dal | Karelerin minimumu = minimumun karesi | `(x y : Nat) : min (x * x) (y * y) = min x y * min x y` | — | LT-0045 | @AutoPyloter |
| [LT-0041](../LemmaTree/Nat/MulMin/LT0041.lean) ⚪ | 🌱 Tohum | x ile kırpılınca çarpan büyütülebilir | `(x y z : Nat) : min x (x * y) = min x (y * (x + z))` | — | — | @AutoPyloter |
| [LT-0085](../LemmaTree/Nat/MulMin/LT0085.lean) ⚪ | 🌱 Tohum | Kesik farkla çarpımı kırpma | `(x y z : Nat) : min x (x * (y - z)) = x * min 1 (y - z)` | — | — | @AutoPyloter |
| [LT-0109](../LemmaTree/Nat/MulMin/LT0109.lean) ⚪ | 🌱 Tohum | Fark ile çarpımın minimumu | `(x y : Nat) : min (x - y) (x * y) = min x (x * y) - min x y` | LT-0027, LT-0056 | — | @AutoPyloter |
| [LT-0116](../LemmaTree/Nat/MulMin/LT0116.lean) ⚪ | 🌱 Tohum | Min içinde çarpımı min ile değiştirme | `(x y : Nat) : min x (x * y * max x y) = min x (min x y * max x y)` | LT-0049, LT-0024 | — | @AutoPyloter |

## Nat/Parity

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0169](../LemmaTree/Nat/Parity/LT0169.lean) | 🌱 Tohum | ebob(x², 4) yalnızca x'in paritesine bağlı | `(x : Nat) : Nat.gcd (x * x) (2 * 2) = Nat.gcd (x % 2) (2 * 2)` | — | — | @AutoPyloter |
| [LT-0170](../LemmaTree/Nat/Parity/LT0170.lean) | 🌱 Tohum | ebob(x, 2) = ebob(2, x·ebob(x, y)) | `(x y : Nat) : Nat.gcd x 2 = Nat.gcd 2 (x * Nat.gcd x y)` | — | — | @AutoPyloter |
| [LT-0171](../LemmaTree/Nat/Parity/LT0171.lean) | 🌱 Tohum | xy'nin paritesi, y yerine ebob(y, 2) ile | `(x y : Nat) : (x * y) % 2 = (x * Nat.gcd y 2) % 2` | — | — | @AutoPyloter |

## Nat/Prime

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0180](../LemmaTree/Nat/Prime/LT0180.lean) | 🌿 Dal | Böleniyle çarpmak en küçük asal çarpanı değiştirmez | `(x d : Nat) (h : d ∣ x) : Nat.minFac x = Nat.minFac (x * d)` | — | LT-0181, LT-0182 | @AutoPyloter |
| [LT-0181](../LemmaTree/Nat/Prime/LT0181.lean) | 🌳 Gövde | minFac(x) = minFac(x · ebob(x, y)) | `(x y : Nat) : Nat.minFac x = Nat.minFac (x * Nat.gcd x y)` | LT-0180 | LT-0235, LT-0236, LT-0247, LT-0257, LT-0260 | @AutoPyloter |
| [LT-0182](../LemmaTree/Nat/Prime/LT0182.lean) | 🌿 Dal | minFac(x) = minFac(x · ebob(y, minFac x)) | `(x y : Nat) : Nat.minFac x = Nat.minFac (x * Nat.gcd y (Nat.minFac x))` | LT-0180 | LT-0244, LT-0254 | @AutoPyloter |
| [LT-0183](../LemmaTree/Nat/Prime/LT0183.lean) | 🌿 Dal | ebob(x, minFac y) ya 1'dir ya da asal | `(x y : Nat) : Nat.gcd x (Nat.minFac y) = Nat.minFac (Nat.gcd x (Nat.minFac y))` | — | LT-0234, LT-0238 | @AutoPyloter |
| [LT-0184](../LemmaTree/Nat/Prime/LT0184.lean) | 🌱 Tohum | ebob(x, y) ile ebob(x, y²) aynı en küçük asal çarpana sahip | `(x y : Nat) : Nat.minFac (Nat.gcd x y) = Nat.minFac (Nat.gcd x (y * y))` | — | — | @AutoPyloter |
| [LT-0185](../LemmaTree/Nat/Prime/LT0185.lean) | 🌳 Gövde | minFac(x·y) = minFac(x · minFac y) | `(x y : Nat) : Nat.minFac (x * y) = Nat.minFac (x * Nat.minFac y)` | — | LT-0203, LT-0205, LT-0207, LT-0219, LT-0222, LT-0227, LT-0230, LT-0232, LT-0233, LT-0236, LT-0247, LT-0254, LT-0260 | @AutoPyloter |
| [LT-0186](../LemmaTree/Nat/Prime/LT0186.lean) | 🌿 Dal | Toplamın asal çarpanı: x'i böler ⇔ y'yi böler | `(x y : Nat) : Nat.gcd x (Nat.minFac (x + y)) = Nat.gcd y (Nat.minFac (x + y))` | — | LT-0221, LT-0238 | @AutoPyloter |
| [LT-0187](../LemmaTree/Nat/Prime/LT0187.lean) | 🌿 Dal | ebob(x, minFac y) = ebob(minFac y, x + y) | `(x y : Nat) : Nat.gcd x (Nat.minFac y) = Nat.gcd (Nat.minFac y) (x + y)` | — | LT-0221, LT-0241 | @AutoPyloter |
| [LT-0188](../LemmaTree/Nat/Prime/LT0188.lean) | 🌱 Tohum | ebob(x, 2) = ebob(x, minFac(x+2)) | `(x : Nat) : Nat.gcd x 2 = Nat.gcd x (Nat.minFac (x + 2))` | — | — | @AutoPyloter |
| [LT-0189](../LemmaTree/Nat/Prime/LT0189.lean) | 🌱 Tohum | x ile x+2'nin en küçük asal çarpanları (ikiz asal yapısı) | `(x : Nat) : Nat.gcd x 2 = Nat.gcd (Nat.minFac x) (Nat.minFac (x + 2))` | — | — | @AutoPyloter |
| [LT-0194](../LemmaTree/Nat/Prime/LT0194.lean) | 🌳 Gövde | Çarpım ile EKOK aynı en küçük asal çarpana sahip | `(x y : Nat) : Nat.minFac (x * y) = Nat.minFac (Nat.lcm x y)` | — | LT-0203, LT-0205, LT-0207, LT-0219, LT-0222, LT-0227, LT-0230, LT-0232, LT-0233, LT-0235, LT-0244, LT-0257 | @AutoPyloter |
| [LT-0197](../LemmaTree/Nat/Prime/LT0197.lean) | 🌱 Tohum | Asal p için φ(p) + 1 = p | `(x : Nat) : Nat.totient (Nat.minFac x) = Nat.totient (1 + Nat.totient (Nat.minFac x))` | — | — | @AutoPyloter |
| [LT-0203](../LemmaTree/Nat/Prime/LT0203.lean) ⚪ | 🌱 Tohum | Türetilmiş: LT-0185 + LT-0194 | `(x y : Nat) : (Nat.minFac ((max x y) * (Nat.minFac y))) = (Nat.minFac (Nat.lcm (max x y) y))` | LT-0185, LT-0194 | — | @AutoPyloter |
| [LT-0205](../LemmaTree/Nat/Prime/LT0205.lean) ⚪ | 🌱 Tohum | Türetilmiş: LT-0185 + LT-0194 | `(x y : Nat) : (Nat.minFac ((x - y) * (Nat.minFac (min x y)))) = (Nat.minFac (Nat.lcm (x - y) (min x y)))` | LT-0185, LT-0194 | — | @AutoPyloter |
| [LT-0207](../LemmaTree/Nat/Prime/LT0207.lean) ⚪ | 🌱 Tohum | Türetilmiş: LT-0185 + LT-0194 | `(x y : Nat) : (Nat.minFac ((max x y) * (Nat.minFac (y - x)))) = (Nat.minFac (Nat.lcm (max x y) (y - x)))` | LT-0185, LT-0194 | — | @AutoPyloter |
| [LT-0219](../LemmaTree/Nat/Prime/LT0219.lean) ⚪ | 🌱 Tohum | Türetilmiş: LT-0185 + LT-0194 | `(x y : Nat) : (Nat.minFac ((max x y) * (Nat.minFac (min x y)))) = (Nat.minFac (Nat.lcm (max x y) (min x y)))` | LT-0185, LT-0194 | — | @AutoPyloter |
| [LT-0221](../LemmaTree/Nat/Prime/LT0221.lean) | 🌿 Dal | Türetilmiş: LT-0186 + LT-0187 | `(x y : Nat) : (Nat.gcd y (Nat.minFac (x + y))) = (Nat.gcd (Nat.minFac (x + y)) (x + (x + y)))` | LT-0186, LT-0187 | LT-0234, LT-0241 | @AutoPyloter |
| [LT-0222](../LemmaTree/Nat/Prime/LT0222.lean) ⚪ | 🌱 Tohum | Türetilmiş: LT-0185 + LT-0194 | `(x y : Nat) : (Nat.minFac ((min x y) * (Nat.minFac (x + y)))) = (Nat.minFac (Nat.lcm (min x y) (x + y)))` | LT-0185, LT-0194 | — | @AutoPyloter |
| [LT-0227](../LemmaTree/Nat/Prime/LT0227.lean) ⚪ | 🌱 Tohum | Türetilmiş: LT-0185 + LT-0194 | `(x y : Nat) : (Nat.minFac ((x - y) * (Nat.minFac (max x y)))) = (Nat.minFac (Nat.lcm (x - y) (max x y)))` | LT-0185, LT-0194 | — | @AutoPyloter |
| [LT-0230](../LemmaTree/Nat/Prime/LT0230.lean) ⚪ | 🌱 Tohum | Türetilmiş: LT-0185 + LT-0194 | `(x y z : Nat) : (Nat.minFac ((max x y) * (Nat.minFac z))) = (Nat.minFac (Nat.lcm (max x y) z))` | LT-0185, LT-0194 | — | @AutoPyloter |
| [LT-0232](../LemmaTree/Nat/Prime/LT0232.lean) ⚪ | 🌱 Tohum | Türetilmiş: LT-0185 + LT-0194 | `(x y : Nat) : (Nat.minFac ((min x y) * (Nat.minFac (max x y)))) = (Nat.minFac (Nat.lcm (min x y) (max x y)))` | LT-0185, LT-0194 | — | @AutoPyloter |
| [LT-0233](../LemmaTree/Nat/Prime/LT0233.lean) | 🌱 Tohum | x · minFac y ile EKOK aynı en küçük asal çarpana sahip | `(x y : Nat) : Nat.minFac (x * Nat.minFac y) = Nat.minFac (Nat.lcm x y)` | LT-0185, LT-0194 | — | @AutoPyloter |
| [LT-0234](../LemmaTree/Nat/Prime/LT0234.lean) | 🌱 Tohum | Türetilmiş: LT-0183 + LT-0221 | `(x y : Nat) : (Nat.minFac (Nat.gcd y (Nat.minFac (x + y)))) = (Nat.gcd (Nat.minFac (x + y)) (x + (x + y)))` | LT-0183, LT-0221 | — | @AutoPyloter |
| [LT-0235](../LemmaTree/Nat/Prime/LT0235.lean) | 🌱 Tohum | Türetilmiş: LT-0181 + LT-0194 | `(x y : Nat) : (Nat.minFac ((x * y) * (Nat.gcd (x * y) x))) = (Nat.minFac (Nat.lcm x y))` | LT-0181, LT-0194 | — | @AutoPyloter |
| [LT-0236](../LemmaTree/Nat/Prime/LT0236.lean) | 🌱 Tohum | Türetilmiş: LT-0181 + LT-0185 | `(x y : Nat) : (Nat.minFac ((x * y) * (Nat.gcd (x * y) x))) = (Nat.minFac (x * (Nat.minFac y)))` | LT-0181, LT-0185 | — | @AutoPyloter |
| [LT-0238](../LemmaTree/Nat/Prime/LT0238.lean) | 🌱 Tohum | Türetilmiş: LT-0186 + LT-0183 | `(x y : Nat) : (Nat.gcd x (Nat.minFac (x + y))) = (Nat.minFac (Nat.gcd y (Nat.minFac (x + y))))` | LT-0186, LT-0183 | — | @AutoPyloter |
| [LT-0241](../LemmaTree/Nat/Prime/LT0241.lean) | 🌱 Tohum | Türetilmiş: LT-0221 + LT-0187 | `(x y : Nat) : (Nat.gcd (Nat.minFac (x + y)) (x + (x + y))) = (Nat.gcd (Nat.minFac (x + y)) (y + (x + y)))` | LT-0221, LT-0187 | — | @AutoPyloter |
| [LT-0244](../LemmaTree/Nat/Prime/LT0244.lean) | 🌱 Tohum | Türetilmiş: LT-0182 + LT-0194 | `(x y z : Nat) : (Nat.minFac ((x * y) * (Nat.gcd z (Nat.minFac (x * y))))) = (Nat.minFac (Nat.lcm x y))` | LT-0182, LT-0194 | — | @AutoPyloter |
| [LT-0247](../LemmaTree/Nat/Prime/LT0247.lean) | 🌱 Tohum | Türetilmiş: LT-0181 + LT-0185 | `(x y : Nat) : (Nat.minFac ((x * y) * (Nat.gcd (x * y) y))) = (Nat.minFac (x * (Nat.minFac y)))` | LT-0181, LT-0185 | — | @AutoPyloter |
| [LT-0254](../LemmaTree/Nat/Prime/LT0254.lean) | 🌱 Tohum | Türetilmiş: LT-0182 + LT-0185 | `(x y z : Nat) : (Nat.minFac ((x * y) * (Nat.gcd z (Nat.minFac (x * y))))) = (Nat.minFac (x * (Nat.minFac y)))` | LT-0182, LT-0185 | — | @AutoPyloter |
| [LT-0257](../LemmaTree/Nat/Prime/LT0257.lean) | 🌱 Tohum | Türetilmiş: LT-0181 + LT-0194 | `(x y z : Nat) : (Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (Nat.lcm x y))` | LT-0181, LT-0194 | — | @AutoPyloter |
| [LT-0260](../LemmaTree/Nat/Prime/LT0260.lean) | 🌱 Tohum | Türetilmiş: LT-0181 + LT-0185 | `(x y z : Nat) : (Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (x * (Nat.minFac y)))` | LT-0181, LT-0185 | — | @AutoPyloter |

## Nat/Sum

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0198](../LemmaTree/Nat/Sum/LT0198.lean) | 🌿 Dal | Cesàro: ebob'a göre gruplanan toplam (range sürümü) | `(F : ℕ → ℕ) (n : ℕ) (hn : n ≠ 0) : ∑ k ∈ Finset.range n, F (Nat.gcd n k) = ∑ d ∈ n.divisors, F d * Nat.totient (n / d)` | — | LT-0199 | @AutoPyloter |
| [LT-0199](../LemmaTree/Nat/Sum/LT0199.lean) | 🌿 Dal | Cesàro teoremi: Σ_{k≤n} F(ebob(n,k)) = Σ_{d|n} F(d)·φ(n/d) | `(F : ℕ → ℕ) (n : ℕ) : ∑ k ∈ Finset.Icc 1 n, F (Nat.gcd n k) = ∑ d ∈ n.divisors, F d * Nat.totient (n / d)` | LT-0198 | LT-0200, LT-0201, LT-0202 | @AutoPyloter |
| [LT-0200](../LemmaTree/Nat/Sum/LT0200.lean) | 🌱 Tohum | Pillai özdeşliği: Σ_{k≤n} ebob(n,k) = Σ_{d|n} d·φ(n/d) | `(n : ℕ) : ∑ k ∈ Finset.Icc 1 n, Nat.gcd n k = ∑ d ∈ n.divisors, d * Nat.totient (n / d)` | LT-0199 | — | @AutoPyloter |
| [LT-0201](../LemmaTree/Nat/Sum/LT0201.lean) | 🌱 Tohum | φ*φ: Σ_{k≤n} φ(ebob(n,k)) = Σ_{d|n} φ(d)·φ(n/d) | `(n : ℕ) : ∑ k ∈ Finset.Icc 1 n, Nat.totient (Nat.gcd n k) = ∑ d ∈ n.divisors, Nat.totient d * Nat.totient (n / d)` | LT-0199 | — | @AutoPyloter |
| [LT-0202](../LemmaTree/Nat/Sum/LT0202.lean) | 🌱 Tohum | Σ_{k≤n} minFac(ebob(n,k)) = Σ_{d|n} minFac(d)·φ(n/d) | `(n : ℕ) : ∑ k ∈ Finset.Icc 1 n, Nat.minFac (Nat.gcd n k) = ∑ d ∈ n.divisors, Nat.minFac d * Nat.totient (n / d)` | LT-0199 | — | @AutoPyloter |

## Nat/TSub

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0017](../LemmaTree/Nat/TSub/LT0017.lean) ⚪ | 🌱 Tohum | İki katın kesik farkı | `(x y : Nat) : (x + x) - (y + y) = (x - y) + (x - y)` | — | — | @AutoPyloter |
| [LT-0020](../LemmaTree/Nat/TSub/LT0020.lean) ⚪ | 🌱 Tohum | İki yönlü kesik farktan biri sıfırdır | `(x y : Nat) : min (x - y) (y - x) = 0` | — | — | @AutoPyloter |
| [LT-0089](../LemmaTree/Nat/TSub/LT0089.lean) | 🌱 Tohum | Ters yöndeki fark hep sıfırdır | `(x y : Nat) : x - y = (x - y) - (y - x)` | — | — | @AutoPyloter |

## Nat/TSubMaxMin

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0001](../LemmaTree/Nat/TSubMaxMin/LT0001.lean) | 🌿 Dal | Ardışık kesik farkların toplamı | `(x y z : Nat) : (x - y) + (y - z) = max x y - min y z` | — | LT-0021 | @AutoPyloter |
| [LT-0002](../LemmaTree/Nat/TSubMaxMin/LT0002.lean) | 🌱 Tohum | Kesik fark artı maksimum | `(x y z : Nat) : (x - y) + max y z = max x y + (z - y)` | — | — | @AutoPyloter |
| [LT-0003](../LemmaTree/Nat/TSubMaxMin/LT0003.lean) | 🌱 Tohum | Kesik fark artı minimum | `(x y z : Nat) : (x - y) + min y z = max x y - (y - z)` | — | — | @AutoPyloter |
| [LT-0004](../LemmaTree/Nat/TSubMaxMin/LT0004.lean) | 🌱 Tohum | y ile z'nin yer değiştirmesi altında değişmezlik | `(x y z : Nat) : min x y - (x - z) = min x z - (x - y)` | — | — | @AutoPyloter |
| [LT-0005](../LemmaTree/Nat/TSubMaxMin/LT0005.lean) | 🌱 Tohum | Kesik farkın minimumu | `(x y z : Nat) : min x (y - z) = y - max z (y - x)` | — | — | @AutoPyloter |
| [LT-0006](../LemmaTree/Nat/TSubMaxMin/LT0006.lean) | 🌱 Tohum | Minimumu kaydırma | `(x y z : Nat) : min x (y - z) = min y (x + z) - z` | — | — | @AutoPyloter |
| [LT-0007](../LemmaTree/Nat/TSubMaxMin/LT0007.lean) | 🌿 Dal | Maksimumu kaydırma | `(x y z : Nat) : max x (y - z) = max y (x + z) - z` | — | LT-0258 | @AutoPyloter |
| [LT-0008](../LemmaTree/Nat/TSubMaxMin/LT0008.lean) | 🌱 Tohum | Toplamın maksimumunu dışarı alma | `(x y z : Nat) : max x (y + z) = y + max z (x - y)` | — | — | @AutoPyloter |
| [LT-0009](../LemmaTree/Nat/TSubMaxMin/LT0009.lean) | 🌱 Tohum | Kesik farkı toplamın içine alma | `(x y z : Nat) : x + (y - z) = (x + y) - min y z` | — | — | @AutoPyloter |
| [LT-0010](../LemmaTree/Nat/TSubMaxMin/LT0010.lean) | 🌱 Tohum | İç içe kesik fark | `(x y z : Nat) : x - (y - z) = (x + z) - max y z` | — | — | @AutoPyloter |
| [LT-0011](../LemmaTree/Nat/TSubMaxMin/LT0011.lean) | 🌿 Dal | Maksimumdan çıkarma | `(x y z : Nat) : x - max y z = max x y - max y z` | — | LT-0058 | @AutoPyloter |
| [LT-0012](../LemmaTree/Nat/TSubMaxMin/LT0012.lean) | 🌱 Tohum | Minimumu kesik farkla yazma | `(x y z : Nat) : x + min y z = (x + y) - (y - z)` | — | — | @AutoPyloter |
| [LT-0013](../LemmaTree/Nat/TSubMaxMin/LT0013.lean) | 🌿 Dal | Kıstırma (clamp) — toplam biçimi | `(x y z : Nat) : max x (min y (x + z)) = x + min z (y - x)` | — | LT-0059 | @AutoPyloter |
| [LT-0015](../LemmaTree/Nat/TSubMaxMin/LT0015.lean) | 🌿 Dal | Alttan kıstırma | `(x y z : Nat) : min x (max y (x - z)) = x - min z (x - y)` | — | LT-0060 | @AutoPyloter |
| [LT-0016](../LemmaTree/Nat/TSubMaxMin/LT0016.lean) | 🌱 Tohum | x ile y arasında gizli simetri | `(x y z : Nat) : min x (y - (z - x)) = min y (x - (z - y))` | — | — | @AutoPyloter |
| [LT-0018](../LemmaTree/Nat/TSubMaxMin/LT0018.lean) | 🌿 Dal | Mutlak fark: toplam = maksimum | `(x y : Nat) : (x - y) + (y - x) = max (x - y) (y - x)` | — | LT-0096, LT-0022 | @AutoPyloter |
| [LT-0019](../LemmaTree/Nat/TSubMaxMin/LT0019.lean) | 🌿 Dal | Maksimum = toplam eksi minimum | `(x y : Nat) : max x y = (x + y) - min x y` | — | LT-0114, LT-0121, LT-0045 | @AutoPyloter |
| [LT-0021](../LemmaTree/Nat/TSubMaxMin/LT0021.lean) | 🌳 Gövde | Mutlak fark = maksimum eksi minimum | `(x y : Nat) : (x - y) + (y - x) = max x y - min x y` | LT-0001 | LT-0028, LT-0029, LT-0030, LT-0031, LT-0110, LT-0022 | @AutoPyloter |
| [LT-0022](../LemmaTree/Nat/TSubMaxMin/LT0022.lean) | 🌿 Dal | İki yönlü farkların maksimumu | `(x y : Nat) : max (x - y) (y - x) = max x y - min x y` | LT-0018, LT-0021 | LT-0032 | @AutoPyloter |
| [LT-0026](../LemmaTree/Nat/TSubMaxMin/LT0026.lean) ⚪ | 🌱 Tohum | Ortak eksilenli farkların minimumu | `(x y z : Nat) : min (x - y) (x - z) = (x - y) - (z - y)` | — | — | @AutoPyloter |
| [LT-0043](../LemmaTree/Nat/TSubMaxMin/LT0043.lean) | 🌿 Dal | x ile z arasında gizli simetri (max) | `(x y z : Nat) : x - (max x y - z) = z - (max y z - x)` | — | LT-0057 | @AutoPyloter |
| [LT-0044](../LemmaTree/Nat/TSubMaxMin/LT0044.lean) | 🌿 Dal | Maksimumdan çıkarmayı ardışık farka açma | `(x y z : Nat) : x - max y z = (x - y) - (z - y)` | — | LT-0058 | @AutoPyloter |
| [LT-0050](../LemmaTree/Nat/TSubMaxMin/LT0050.lean) | 🌿 Dal | Alttan kıstırmada sıra değişimi | `(x y z : Nat) : min x (max y (x - z)) = max (min x y) (x - z)` | — | LT-0060 | @AutoPyloter |
| [LT-0051](../LemmaTree/Nat/TSubMaxMin/LT0051.lean) | 🌿 Dal | Üç katlı kesik fark | `(x y z : Nat) : x - (y - (z - x)) = min x (max x z - y)` | — | LT-0215 | @AutoPyloter |
| [LT-0052](../LemmaTree/Nat/TSubMaxMin/LT0052.lean) | 🌱 Tohum | Kırpılmış kesik farkın çözülmesi | `(x y : Nat) : min x (y - (x - y)) = min x y - (x - y)` | — | — | @AutoPyloter |
| [LT-0053](../LemmaTree/Nat/TSubMaxMin/LT0053.lean) | 🌿 Dal | x ile y arasında gizli simetri (toplamlı) | `(x y z : Nat) : max x (y + (x - z)) = max y (x + (y - z))` | — | LT-0086 | @AutoPyloter |
| [LT-0054](../LemmaTree/Nat/TSubMaxMin/LT0054.lean) | 🌱 Tohum | Maksimumu aşan kısmı ekleme | `(x y z : Nat) : x + (y - max x z) = max x (y - (z - x))` | — | — | @AutoPyloter |
| [LT-0055](../LemmaTree/Nat/TSubMaxMin/LT0055.lean) | 🌱 Tohum | Maksimuma fazlalığı ekleme | `(x y : Nat) : max x (y + (y - x)) = max x y + (y - x)` | — | — | @AutoPyloter |
| [LT-0056](../LemmaTree/Nat/TSubMaxMin/LT0056.lean) | 🌿 Dal | Minimumdan çıkarmada çıkanı kırpma | `(x y z : Nat) : min x y - z = min x y - min x z` | — | LT-0109 | @AutoPyloter |
| [LT-0057](../LemmaTree/Nat/TSubMaxMin/LT0057.lean) | 🌱 Tohum | Minimum, maksimumun fazlasıyla yazılır | `(x z : Nat) : min x z = z - (max x z - x)` | LT-0043 | — | @AutoPyloter |
| [LT-0058](../LemmaTree/Nat/TSubMaxMin/LT0058.lean) ⚪ | 🌱 Tohum | Ardışık farkın iki maksimumla yazılışı | `(x y z : Nat) : (x - y) - (z - y) = max x y - max y z` | LT-0011, LT-0044 | — | @AutoPyloter |
| [LT-0059](../LemmaTree/Nat/TSubMaxMin/LT0059.lean) | 🌱 Tohum | Kıstırmanın iki biçiminin birleşimi | `(x y z : Nat) : min (max x y) (x + z) = x + min z (y - x)` | LT-0013, LT-0014 | — | @AutoPyloter |
| [LT-0060](../LemmaTree/Nat/TSubMaxMin/LT0060.lean) | 🌱 Tohum | Alttan kıstırmanın iki biçiminin birleşimi | `(x y z : Nat) : max (min x y) (x - z) = x - min z (x - y)` | LT-0015, LT-0050 | — | @AutoPyloter |
| [LT-0074](../LemmaTree/Nat/TSubMaxMin/LT0074.lean) | 🌿 Dal | x ile y arasında gizli simetri (min'li) | `(x y z : Nat) : x + (y - min x z) = y + (x - min y z)` | — | LT-0087 | @AutoPyloter |
| [LT-0075](../LemmaTree/Nat/TSubMaxMin/LT0075.lean) | 🌱 Tohum | Kırpılmış toplamı farkla yazma | `(x y z : Nat) : min x (y + (x - z)) = x - (min x z - y)` | — | — | @AutoPyloter |
| [LT-0082](../LemmaTree/Nat/TSubMaxMin/LT0082.lean) | 🌿 Dal | Maksimumdaki fazlalığı minimumla yazma | `(x y z : Nat) : max x (y + (x - z)) = x + (y - min x z)` | — | LT-0086, LT-0087 | @AutoPyloter |
| [LT-0083](../LemmaTree/Nat/TSubMaxMin/LT0083.lean) | 🌱 Tohum | Toplam ile iç farkın maksimum biçimi | `(x y z : Nat) : x + (y - (x - z)) = max x (y + min x z)` | — | — | @AutoPyloter |
| [LT-0084](../LemmaTree/Nat/TSubMaxMin/LT0084.lean) ⚪ | 🌱 Tohum | Toplam pozitif ⇔ en büyük pozitif | `(x y z : Nat) : min 1 (x + (y + z)) = min 1 (max x (y + z))` | — | — | @AutoPyloter |
| [LT-0086](../LemmaTree/Nat/TSubMaxMin/LT0086.lean) | 🌱 Tohum | İki gizli simetrinin buluşması | `(x y z : Nat) : x + (y - min x z) = max y (x + (y - z))` | LT-0082, LT-0053 | — | @AutoPyloter |
| [LT-0087](../LemmaTree/Nat/TSubMaxMin/LT0087.lean) | 🌱 Tohum | Maksimumdaki fazlalık, rolleri değiştirerek | `(x y z : Nat) : max x (y + (x - z)) = y + (x - min y z)` | LT-0082, LT-0074 | — | @AutoPyloter |
| [LT-0210](../LemmaTree/Nat/TSubMaxMin/LT0210.lean) | 🌿 Dal | Koşulsuz toplama–kesik çıkarma birleşmesi (max biçimi) | `(x y z : Nat) : x + (y - z) = (x + max y z) - z` | — | LT-0242 | @AutoPyloter |
| [LT-0211](../LemmaTree/Nat/TSubMaxMin/LT0211.lean) | 🌱 Tohum | Toplama ile kesik farkın max ile yazılışı | `(x y z : Nat) : x + (y - z) = max x ((x + y) - z)` | — | — | @AutoPyloter |
| [LT-0213](../LemmaTree/Nat/TSubMaxMin/LT0213.lean) | 🌿 Dal | Koşulsuz iç içe kesik çıkarma (min biçimi) | `(x y z : Nat) : x - (y - z) = min x ((x + z) - y)` | — | LT-0214 | @AutoPyloter |
| [LT-0214](../LemmaTree/Nat/TSubMaxMin/LT0214.lean) | 🌱 Tohum | Kesik farkla kırpılmış minimum | `(x y z : Nat) : min x (y - z) = x - ((x + z) - y)` | LT-0213 | — | @AutoPyloter |
| [LT-0215](../LemmaTree/Nat/TSubMaxMin/LT0215.lean) | 🌱 Tohum | Üç katlı kesik farkın min biçimi | `(x y z : Nat) : min x (y - (z - x)) = x - (max x z - y)` | LT-0051 | — | @AutoPyloter |
| [LT-0242](../LemmaTree/Nat/TSubMaxMin/LT0242.lean) | 🌱 Tohum | Türetilmiş: LT-0063 + LT-0210 | `(x y : Nat) : (Nat.gcd (x - y) (y - x)) = (((x - y) + (max y x)) - x)` | LT-0063, LT-0210 | — | @AutoPyloter |

## Nat/Totient

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0128](../LemmaTree/Nat/Totient/LT0128.lean) | 🌱 Tohum | φ(x), φ(xy)'yi böler | `(x y : Nat) : Nat.totient x = Nat.gcd (Nat.totient x) (Nat.totient (x * y))` | — | — | @AutoPyloter |
| [LT-0129](../LemmaTree/Nat/Totient/LT0129.lean) | 🌿 Dal | φ(x·ebob(x,y)) = φ(x)·ebob(x,y) | `(x y : Nat) : Nat.totient (x * Nat.gcd x y) = Nat.totient x * Nat.gcd x y` | — | LT-0152 | @AutoPyloter |
| [LT-0140](../LemmaTree/Nat/Totient/LT0140.lean) | 🌿 Dal | 3 ve üstünde φ en az 2 | `(n : Nat) (h : 3 ≤ n) : 2 ≤ Nat.totient n` | — | LT-0143, LT-0144 | @AutoPyloter |
| [LT-0141](../LemmaTree/Nat/Totient/LT0141.lean) | 🌱 Tohum | φ(x), φ(ekok x y)'yi böler | `(x y : Nat) : Nat.totient (Nat.lcm x y) = Nat.lcm (Nat.totient x) (Nat.totient (Nat.lcm x y))` | — | — | @AutoPyloter |
| [LT-0142](../LemmaTree/Nat/Totient/LT0142.lean) ⚪ | 🌱 Tohum | φ(x+1) ≤ x, min ile | `(x : Nat) : Nat.totient (x + min x 1) = min x (Nat.totient (x + 1))` | — | — | @AutoPyloter |
| [LT-0143](../LemmaTree/Nat/Totient/LT0143.lean) ⚪ | 🌱 Tohum | φ(min x 3) = min 2 φ(x) | `(x : Nat) : Nat.totient (min x 3) = min 2 (Nat.totient x)` | LT-0140 | — | @AutoPyloter |
| [LT-0144](../LemmaTree/Nat/Totient/LT0144.lean) ⚪ | 🌱 Tohum | φ(1 + min x 2) = min 2 φ(x+1) | `(x : Nat) : Nat.totient (1 + min x 2) = min 2 (Nat.totient (x + 1))` | LT-0140 | — | @AutoPyloter |
| [LT-0145](../LemmaTree/Nat/Totient/LT0145.lean) | 🌱 Tohum | φ(φ(x)) ≤ x + y | `(x y : Nat) : Nat.totient (Nat.totient x) = min (Nat.totient (Nat.totient x)) (x + y)` | — | — | @AutoPyloter |
| [LT-0146](../LemmaTree/Nat/Totient/LT0146.lean) ⚪ | 🌱 Tohum | max(φx, x−1) = max(φφx, x−1) | `(x : Nat) : max (Nat.totient x) (x - 1) = max (Nat.totient (Nat.totient x)) (x - 1)` | — | — | @AutoPyloter |
| [LT-0147](../LemmaTree/Nat/Totient/LT0147.lean) | 🌱 Tohum | φ(x) − y = φ(max x y) − y | `(x y : Nat) : Nat.totient x - y = Nat.totient (max x y) - y` | — | — | @AutoPyloter |
| [LT-0148](../LemmaTree/Nat/Totient/LT0148.lean) ⚪ | 🌱 Tohum | φ(max x (1 − y)) = max φ(x) (1 − y) | `(x y : Nat) : Nat.totient (max x (1 - y)) = max (Nat.totient x) (1 - y)` | — | — | @AutoPyloter |
| [LT-0149](../LemmaTree/Nat/Totient/LT0149.lean) | 🌿 Dal | φ(2x) = φ(x · ebob(x, 2)) | `(x : Nat) : Nat.totient (x * 2) = Nat.totient (x * Nat.gcd x 2)` | — | LT-0152 | @AutoPyloter |
| [LT-0150](../LemmaTree/Nat/Totient/LT0150.lean) | 🌿 Dal | φ(min x xy) = min φ(x) φ(xy) | `(x y : Nat) : Nat.totient (min x (x * y)) = min (Nat.totient x) (Nat.totient (x * y))` | — | LT-0159 | @AutoPyloter |
| [LT-0151](../LemmaTree/Nat/Totient/LT0151.lean) ⚪ | 🌿 Dal | φ(min x xy) = φ(x)·min y 1 | `(x y : Nat) : Nat.totient (min x (x * y)) = Nat.totient x * min y 1` | — | LT-0159 | @AutoPyloter |
| [LT-0152](../LemmaTree/Nat/Totient/LT0152.lean) | 🌱 Tohum | φ(2x) = φ(x) · ebob(x, 2) | `(x : Nat) : Nat.totient (x * 2) = Nat.totient x * Nat.gcd x 2` | LT-0149, LT-0129 | — | @AutoPyloter |
| [LT-0159](../LemmaTree/Nat/Totient/LT0159.lean) | 🌱 Tohum | min(φx, φ(xy)) = φ(x)·min y 1 | `(x y : Nat) : min (Nat.totient x) (Nat.totient (x * y)) = Nat.totient x * min y 1` | LT-0150, LT-0151 | — | @AutoPyloter |
| [LT-0174](../LemmaTree/Nat/Totient/LT0174.lean) | 🌱 Tohum | φ(x mod y) < y | `(x y : Nat) : Nat.totient (x % y) = Nat.totient (x % y) % y` | — | — | @AutoPyloter |
| [LT-0193](../LemmaTree/Nat/Totient/LT0193.lean) | 🌱 Tohum | ebob(x, φx) = ebob(x, x − φx) | `(x : Nat) : Nat.gcd x (Nat.totient x) = Nat.gcd x (x - Nat.totient x)` | — | — | @AutoPyloter |

# Lemma Kataloğu

> Bu dosya `python scripts/lt.py katalog` ile otomatik üretilir. Elle düzenlemeyin.

**45** lemma · **1** katkıcı · en derin nesil: **3** · 🍎 Meyve: **0** · 🌳 Gövde: **1** · 🌿 Dal: **6** · 🌱 Tohum: **38**

Seviyeler: 🌱 Tohum (henüz kullanılmadı) · 🌿 Dal (1–4 lemma kullanıyor) · 🌳 Gövde (5+ lemma kullanıyor) · 🍎 Meyve (Mathlib'e kabul edildi). Ayrıntı: [YONETIM.md](../YONETIM.md)

## Nat/Dist

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0028](../LemmaTree/Nat/Dist/LT0028.lean) | 🌿 Dal | Mutlak fark için üçgen eşitsizliği | `(x y z : Nat) : (x - z) + (z - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y))` | LT-0021 | LT-0033 | @AutoPyloter |
| [LT-0029](../LemmaTree/Nat/Dist/LT0029.lean) | 🌱 Tohum | Mutlak fark sıfırsa sayılar eşittir | `(x y : Nat) : (x - y) + (y - x) = 0 ↔ x = y` | LT-0021 | — | @AutoPyloter |
| [LT-0030](../LemmaTree/Nat/Dist/LT0030.lean) | 🌱 Tohum | Mutlak fark ötelemeyle değişmez | `(x y z : Nat) : ((x + z) - (y + z)) + ((y + z) - (x + z)) = (x - y) + (y - x)` | LT-0021 | — | @AutoPyloter |
| [LT-0031](../LemmaTree/Nat/Dist/LT0031.lean) | 🌱 Tohum | Mutlak fark büyük sayıyı aşamaz | `(x y : Nat) : (x - y) + (y - x) ≤ max x y` | LT-0021 | — | @AutoPyloter |
| [LT-0032](../LemmaTree/Nat/Dist/LT0032.lean) | 🌱 Tohum | İki yönlü farkların maksimumu artı minimum = maksimum | `(x y : Nat) : max (x - y) (y - x) + min x y = max x y` | LT-0022 | — | @AutoPyloter |
| [LT-0033](../LemmaTree/Nat/Dist/LT0033.lean) | 🌱 Tohum | Dört nokta için üçgen eşitsizliği | `(x y z w : Nat) : (x - w) + (w - x) ≤ ((x - y) + (y - x)) + ((y - z) + (z - y)) + ((z - w) + (w - z))` | LT-0028 | — | @AutoPyloter |

## Nat/MaxMin

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0014](../LemmaTree/Nat/MaxMin/LT0014.lean) | 🌱 Tohum | Kıstırma (clamp) — sıra değişimi | `(x y z : Nat) : max x (min y (x + z)) = min (max x y) (x + z)` | — | — | @AutoPyloter |

## Nat/MulMax

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0034](../LemmaTree/Nat/MulMax/LT0034.lean) | 🌱 Tohum | Toplamla çarpımın maksimumu | `(x y : Nat) : max x (y * (x + y)) = (x + y) * max y 1` | — | — | @AutoPyloter |
| [LT-0035](../LemmaTree/Nat/MulMax/LT0035.lean) | 🌱 Tohum | Maksimumla çarpımın maksimumu | `(x y : Nat) : max x (y * max x y) = max x y * max y 1` | — | — | @AutoPyloter |
| [LT-0036](../LemmaTree/Nat/MulMax/LT0036.lean) | 🌱 Tohum | Toplananı maksimumdan dışarı alma (çarpımlı) | `(x y : Nat) : max x (y + (x * y)) = y + max x (x * y)` | — | — | @AutoPyloter |
| [LT-0037](../LemmaTree/Nat/MulMax/LT0037.lean) | 🌱 Tohum | İki ile kırpılmış çarpım | `(x y : Nat) : x * max y (1 + 1) = max (x + x) (x * y)` | — | — | @AutoPyloter |
| [LT-0042](../LemmaTree/Nat/MulMax/LT0042.lean) | 🌱 Tohum | Çapraz simetri (max): x·max(y, yz) = y·max(x, xz) | `(x y z : Nat) : x * max y (y * z) = y * max x (x * z)` | — | — | @AutoPyloter |
| [LT-0045](../LemmaTree/Nat/MulMax/LT0045.lean) | 🌱 Tohum | Karelerin maksimumu = maksimumun karesi | `(x y : Nat) : max (x * x) (y * y) = max x y * max x y` | LT-0019, LT-0040 | — | @AutoPyloter |

## Nat/MulMin

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0023](../LemmaTree/Nat/MulMin/LT0023.lean) | 🌱 Tohum | Çapraz simetri: x·min(y, yz) = y·min(x, xz) | `(x y z : Nat) : x * min y (y * z) = y * min x (x * z)` | — | — | @AutoPyloter |
| [LT-0024](../LemmaTree/Nat/MulMin/LT0024.lean) | 🌱 Tohum | x ile kırpılınca min(y,z) yerine y·z | `(x y z : Nat) : min x (x * min y z) = min x (x * (y * z))` | — | — | @AutoPyloter |
| [LT-0025](../LemmaTree/Nat/MulMin/LT0025.lean) | 🌱 Tohum | Çift kırpmada çarpanı değiştirme | `(x y z : Nat) : min x (min y (x * z)) = min x (min y (y * z))` | — | — | @AutoPyloter |
| [LT-0027](../LemmaTree/Nat/MulMin/LT0027.lean) | 🌱 Tohum | Çarpımla kırpılan farkı dışarı alma | `(x y z : Nat) : min (x - y) (x * z) = min x (x * z) - y` | — | — | @AutoPyloter |
| [LT-0038](../LemmaTree/Nat/MulMin/LT0038.lean) | 🌱 Tohum | Çarpanın sıfır-bir anahtarı | `(x y z : Nat) : min x (min y (x * z)) = min x y * min z 1` | — | — | @AutoPyloter |
| [LT-0039](../LemmaTree/Nat/MulMin/LT0039.lean) | 🌱 Tohum | Toplam, x sıfır değilse korunur | `(x y : Nat) : x + min y (x * y) = (x + y) * min x 1` | — | — | @AutoPyloter |
| [LT-0040](../LemmaTree/Nat/MulMin/LT0040.lean) | 🌿 Dal | Karelerin minimumu = minimumun karesi | `(x y : Nat) : min (x * x) (y * y) = min x y * min x y` | — | LT-0045 | @AutoPyloter |
| [LT-0041](../LemmaTree/Nat/MulMin/LT0041.lean) | 🌱 Tohum | x ile kırpılınca çarpan büyütülebilir | `(x y z : Nat) : min x (x * y) = min x (y * (x + z))` | — | — | @AutoPyloter |

## Nat/TSub

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0017](../LemmaTree/Nat/TSub/LT0017.lean) | 🌱 Tohum | İki katın kesik farkı | `(x y : Nat) : (x + x) - (y + y) = (x - y) + (x - y)` | — | — | @AutoPyloter |
| [LT-0020](../LemmaTree/Nat/TSub/LT0020.lean) | 🌱 Tohum | İki yönlü kesik farktan biri sıfırdır | `(x y : Nat) : min (x - y) (y - x) = 0` | — | — | @AutoPyloter |

## Nat/TSubMaxMin

| ID | Seviye | Başlık | İfade | Bağımlı | Kullanan | Yazar |
|---|---|---|---|---|---|---|
| [LT-0001](../LemmaTree/Nat/TSubMaxMin/LT0001.lean) | 🌿 Dal | Ardışık kesik farkların toplamı | `(x y z : Nat) : (x - y) + (y - z) = max x y - min y z` | — | LT-0021 | @AutoPyloter |
| [LT-0002](../LemmaTree/Nat/TSubMaxMin/LT0002.lean) | 🌱 Tohum | Kesik fark artı maksimum | `(x y z : Nat) : (x - y) + max y z = max x y + (z - y)` | — | — | @AutoPyloter |
| [LT-0003](../LemmaTree/Nat/TSubMaxMin/LT0003.lean) | 🌱 Tohum | Kesik fark artı minimum | `(x y z : Nat) : (x - y) + min y z = max x y - (y - z)` | — | — | @AutoPyloter |
| [LT-0004](../LemmaTree/Nat/TSubMaxMin/LT0004.lean) | 🌱 Tohum | y ile z'nin yer değiştirmesi altında değişmezlik | `(x y z : Nat) : min x y - (x - z) = min x z - (x - y)` | — | — | @AutoPyloter |
| [LT-0005](../LemmaTree/Nat/TSubMaxMin/LT0005.lean) | 🌱 Tohum | Kesik farkın minimumu | `(x y z : Nat) : min x (y - z) = y - max z (y - x)` | — | — | @AutoPyloter |
| [LT-0006](../LemmaTree/Nat/TSubMaxMin/LT0006.lean) | 🌱 Tohum | Minimumu kaydırma | `(x y z : Nat) : min x (y - z) = min y (x + z) - z` | — | — | @AutoPyloter |
| [LT-0007](../LemmaTree/Nat/TSubMaxMin/LT0007.lean) | 🌱 Tohum | Maksimumu kaydırma | `(x y z : Nat) : max x (y - z) = max y (x + z) - z` | — | — | @AutoPyloter |
| [LT-0008](../LemmaTree/Nat/TSubMaxMin/LT0008.lean) | 🌱 Tohum | Toplamın maksimumunu dışarı alma | `(x y z : Nat) : max x (y + z) = y + max z (x - y)` | — | — | @AutoPyloter |
| [LT-0009](../LemmaTree/Nat/TSubMaxMin/LT0009.lean) | 🌱 Tohum | Kesik farkı toplamın içine alma | `(x y z : Nat) : x + (y - z) = (x + y) - min y z` | — | — | @AutoPyloter |
| [LT-0010](../LemmaTree/Nat/TSubMaxMin/LT0010.lean) | 🌱 Tohum | İç içe kesik fark | `(x y z : Nat) : x - (y - z) = (x + z) - max y z` | — | — | @AutoPyloter |
| [LT-0011](../LemmaTree/Nat/TSubMaxMin/LT0011.lean) | 🌱 Tohum | Maksimumdan çıkarma | `(x y z : Nat) : x - max y z = max x y - max y z` | — | — | @AutoPyloter |
| [LT-0012](../LemmaTree/Nat/TSubMaxMin/LT0012.lean) | 🌱 Tohum | Minimumu kesik farkla yazma | `(x y z : Nat) : x + min y z = (x + y) - (y - z)` | — | — | @AutoPyloter |
| [LT-0013](../LemmaTree/Nat/TSubMaxMin/LT0013.lean) | 🌱 Tohum | Kıstırma (clamp) — toplam biçimi | `(x y z : Nat) : max x (min y (x + z)) = x + min z (y - x)` | — | — | @AutoPyloter |
| [LT-0015](../LemmaTree/Nat/TSubMaxMin/LT0015.lean) | 🌱 Tohum | Alttan kıstırma | `(x y z : Nat) : min x (max y (x - z)) = x - min z (x - y)` | — | — | @AutoPyloter |
| [LT-0016](../LemmaTree/Nat/TSubMaxMin/LT0016.lean) | 🌱 Tohum | x ile y arasında gizli simetri | `(x y z : Nat) : min x (y - (z - x)) = min y (x - (z - y))` | — | — | @AutoPyloter |
| [LT-0018](../LemmaTree/Nat/TSubMaxMin/LT0018.lean) | 🌿 Dal | Mutlak fark: toplam = maksimum | `(x y : Nat) : (x - y) + (y - x) = max (x - y) (y - x)` | — | LT-0022 | @AutoPyloter |
| [LT-0019](../LemmaTree/Nat/TSubMaxMin/LT0019.lean) | 🌿 Dal | Maksimum = toplam eksi minimum | `(x y : Nat) : max x y = (x + y) - min x y` | — | LT-0045 | @AutoPyloter |
| [LT-0021](../LemmaTree/Nat/TSubMaxMin/LT0021.lean) | 🌳 Gövde | Mutlak fark = maksimum eksi minimum | `(x y : Nat) : (x - y) + (y - x) = max x y - min x y` | LT-0001 | LT-0028, LT-0029, LT-0030, LT-0031, LT-0022 | @AutoPyloter |
| [LT-0022](../LemmaTree/Nat/TSubMaxMin/LT0022.lean) | 🌿 Dal | İki yönlü farkların maksimumu | `(x y : Nat) : max (x - y) (y - x) = max x y - min x y` | LT-0018, LT-0021 | LT-0032 | @AutoPyloter |
| [LT-0026](../LemmaTree/Nat/TSubMaxMin/LT0026.lean) | 🌱 Tohum | Ortak eksilenli farkların minimumu | `(x y z : Nat) : min (x - y) (x - z) = (x - y) - (z - y)` | — | — | @AutoPyloter |
| [LT-0043](../LemmaTree/Nat/TSubMaxMin/LT0043.lean) | 🌱 Tohum | x ile z arasında gizli simetri (max) | `(x y z : Nat) : x - (max x y - z) = z - (max y z - x)` | — | — | @AutoPyloter |
| [LT-0044](../LemmaTree/Nat/TSubMaxMin/LT0044.lean) | 🌱 Tohum | Maksimumdan çıkarmayı ardışık farka açma | `(x y z : Nat) : x - max y z = (x - y) - (z - y)` | — | — | @AutoPyloter |

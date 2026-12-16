# Türetme turu · turetme-2026-12-16-0757

217 lemmadan 13206 zincir adayı · 120 tanesi Lean'de denendi · **50** kütüphanesiz kanıtlandı · **70** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 180 aday ağaçta zaten olduğu için Lean'e gönderilmedi (atomlu-sınıf 145, bir-adım 12, sınır-koruması 1, örnek 22).

- 2 lemmalık zincir: 48 denendi, 29 yalnızca kütüphaneyle
- 3 lemmalık zincir: 52 denendi, 39 yalnızca kütüphaneyle
- 4 lemmalık zincir: 17 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 3 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0241** `(Nat.gcd (Nat.minFac (x + y)) (x + (x + y))) = (Nat.gcd (Nat.minFac (x + y)) (y + (x + y)))` ← LT-0221, LT-0187
- **LT-0242** `(Nat.gcd (x - y) (y - x)) = (((x - y) + (max y x)) - x)` ← LT-0063, LT-0210

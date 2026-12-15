# Türetme turu · turetme-2026-12-15-0756

210 lemmadan 13183 zincir adayı · 120 tanesi Lean'de denendi · **56** kütüphanesiz kanıtlandı · **64** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 175 aday ağaçta zaten olduğu için Lean'e gönderilmedi (atomlu-sınıf 142, bir-adım 13, örnek 20).

- 2 lemmalık zincir: 49 denendi, 25 yalnızca kütüphaneyle
- 3 lemmalık zincir: 51 denendi, 37 yalnızca kütüphaneyle
- 4 lemmalık zincir: 17 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 3 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0234** `(Nat.minFac (Nat.gcd y (Nat.minFac (x + y)))) = (Nat.gcd (Nat.minFac (x + y)) (x + (x + y)))` ← LT-0183, LT-0221
- **LT-0235** `(Nat.minFac ((x * y) * (Nat.gcd (x * y) x))) = (Nat.minFac (Nat.lcm x y))` ← LT-0181, LT-0194

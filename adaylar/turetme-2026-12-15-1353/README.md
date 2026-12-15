# Türetme turu · turetme-2026-12-15-1353

212 lemmadan 13181 zincir adayı · 120 tanesi Lean'de denendi · **52** kütüphanesiz kanıtlandı · **68** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 179 aday ağaçta zaten olduğu için Lean'e gönderilmedi (atomlu-sınıf 153, bir-adım 8, örnek 18).

- 2 lemmalık zincir: 51 denendi, 29 yalnızca kütüphaneyle
- 3 lemmalık zincir: 49 denendi, 37 yalnızca kütüphaneyle
- 4 lemmalık zincir: 17 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 3 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0236** `(Nat.minFac ((x * y) * (Nat.gcd (x * y) x))) = (Nat.minFac (x * (Nat.minFac y)))` ← LT-0181, LT-0185
- **LT-0237** `(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (x * (Nat.gcd (x + y) x)))` ← LT-0070, LT-0068

# Türetme turu · turetme-2026-12-09-0926

146 lemmadan 6475 zincir adayı · 156 tanesi Lean'de denendi · **125** kütüphanesiz kanıtlandı · **31** yalnızca kütüphaneyle kanıtlandı

- 2 lemmalık zincir: 50 denendi, 6 yalnızca kütüphaneyle
- 3 lemmalık zincir: 50 denendi, 12 yalnızca kütüphaneyle
- 4 lemmalık zincir: 47 denendi, 11 yalnızca kütüphaneyle
- 5 lemmalık zincir: 9 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0164** `(Nat.gcd (x + y) (y * ((x + y) + y))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))` ← LT-0067, LT-0062, LT-0068, LT-0113
- **LT-0165** `(Nat.gcd (x + y) (y * x)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))` ← LT-0062, LT-0070, LT-0068

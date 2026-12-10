# Türetme turu · turetme-2026-12-10-0444

181 lemmadan 10934 zincir adayı · 99 tanesi Lean'de denendi · **63** kütüphanesiz kanıtlandı · **36** yalnızca kütüphaneyle kanıtlandı

- 2 lemmalık zincir: 30 denendi, 17 yalnızca kütüphaneyle
- 3 lemmalık zincir: 30 denendi, 19 yalnızca kütüphaneyle
- 4 lemmalık zincir: 30 denendi, 0 yalnızca kütüphaneyle
- 5 lemmalık zincir: 9 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0205** `(Nat.minFac ((x - y) * (Nat.minFac (min x y)))) = (Nat.minFac (Nat.lcm (x - y) (min x y)))` ← LT-0185, LT-0194
- **LT-0206** `(Nat.gcd (x + y) (x * ((x + y) + y))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))` ← LT-0122, LT-0165

# Türetme turu · turetme-2026-12-11-1714

198 lemmadan 13244 zincir adayı · 120 tanesi Lean'de denendi · **89** kütüphanesiz kanıtlandı · **31** yalnızca kütüphaneyle kanıtlandı

- 2 lemmalık zincir: 30 denendi, 13 yalnızca kütüphaneyle
- 3 lemmalık zincir: 30 denendi, 18 yalnızca kütüphaneyle
- 4 lemmalık zincir: 30 denendi, 0 yalnızca kütüphaneyle
- 5 lemmalık zincir: 30 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0222** `(Nat.minFac ((min x y) * (Nat.minFac (x + y)))) = (Nat.minFac (Nat.lcm (min x y) (x + y)))` ← LT-0185, LT-0194
- **LT-0223** `(Nat.gcd (x + y) (x * ((x + y) + y))) = (Nat.gcd (x + y) (y * (y % (x + y))))` ← LT-0067, LT-0062, LT-0166

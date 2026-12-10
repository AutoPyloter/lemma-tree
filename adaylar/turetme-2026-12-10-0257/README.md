# Türetme turu · turetme-2026-12-10-0257

179 lemmadan 10936 zincir adayı · 99 tanesi Lean'de denendi · **59** kütüphanesiz kanıtlandı · **40** yalnızca kütüphaneyle kanıtlandı

- 2 lemmalık zincir: 30 denendi, 15 yalnızca kütüphaneyle
- 3 lemmalık zincir: 30 denendi, 22 yalnızca kütüphaneyle
- 4 lemmalık zincir: 30 denendi, 3 yalnızca kütüphaneyle
- 5 lemmalık zincir: 9 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0203** `(Nat.minFac ((max x y) * (Nat.minFac y))) = (Nat.minFac (Nat.lcm (max x y) y))` ← LT-0185, LT-0194
- **LT-0204** `(Nat.gcd (x + y) (y * (Nat.gcd (x + y) x))) = (Nat.gcd (x + y) (y * (y % (x + y))))` ← LT-0164, LT-0067, LT-0166

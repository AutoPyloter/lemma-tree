# Türetme turu · turetme-2026-12-13-0526

205 lemmadan 13239 zincir adayı · 120 tanesi Lean'de denendi · **86** kütüphanesiz kanıtlandı · **34** yalnızca kütüphaneyle kanıtlandı

- 2 lemmalık zincir: 30 denendi, 17 yalnızca kütüphaneyle
- 3 lemmalık zincir: 30 denendi, 17 yalnızca kütüphaneyle
- 4 lemmalık zincir: 30 denendi, 0 yalnızca kütüphaneyle
- 5 lemmalık zincir: 30 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0229** `(Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (y % (x + y))))` ← LT-0067, LT-0068, LT-0204
- **LT-0230** `(Nat.minFac ((max x y) * (Nat.minFac z))) = (Nat.minFac (Nat.lcm (max x y) z))` ← LT-0185, LT-0194

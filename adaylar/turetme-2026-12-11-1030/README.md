# Türetme turu · turetme-2026-12-11-1030

195 lemmadan 13248 zincir adayı · 120 tanesi Lean'de denendi · **87** kütüphanesiz kanıtlandı · **33** yalnızca kütüphaneyle kanıtlandı

- 2 lemmalık zincir: 30 denendi, 16 yalnızca kütüphaneyle
- 3 lemmalık zincir: 30 denendi, 16 yalnızca kütüphaneyle
- 4 lemmalık zincir: 30 denendi, 1 yalnızca kütüphaneyle
- 5 lemmalık zincir: 30 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0219** `(Nat.minFac ((max x y) * (Nat.minFac (min x y)))) = (Nat.minFac (Nat.lcm (max x y) (min x y)))` ← LT-0185, LT-0194
- **LT-0220** `(Nat.gcd (x + y) (x * z)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) z)))` ← LT-0062, LT-0068

# Türetme turu · turetme-2026-12-09-1830

171 lemmadan 10134 zincir adayı · 99 tanesi Lean'de denendi · **66** kütüphanesiz kanıtlandı · **33** yalnızca kütüphaneyle kanıtlandı

- 2 lemmalık zincir: 30 denendi, 13 yalnızca kütüphaneyle
- 3 lemmalık zincir: 30 denendi, 18 yalnızca kütüphaneyle
- 4 lemmalık zincir: 30 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 9 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0190** `(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (y * (x % (x + y))))` ← LT-0062, LT-0166, LT-0175
- **LT-0191** `(Nat.gcd z (x * (z + (z + (max x y))))) = (Nat.gcd z (x * ((max x y) % z)))` ← LT-0112, LT-0068, LT-0166

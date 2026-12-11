# Türetme turu · turetme-2026-12-11-0047

193 lemmadan 13252 zincir adayı · 120 tanesi Lean'de denendi · **91** kütüphanesiz kanıtlandı · **29** yalnızca kütüphaneyle kanıtlandı

- 2 lemmalık zincir: 30 denendi, 10 yalnızca kütüphaneyle
- 3 lemmalık zincir: 30 denendi, 17 yalnızca kütüphaneyle
- 4 lemmalık zincir: 30 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 30 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0217** `(Nat.gcd (x + y) (y * (Nat.gcd (x + y) y))) = (Nat.gcd (x + y) (x * (x % (x + y))))` ← LT-0068, LT-0062, LT-0176
- **LT-0218** `(Nat.gcd (x + y) (x * (Nat.gcd (x + y) z))) = (Nat.gcd (x + y) (y * (z % (x + y))))` ← LT-0068, LT-0062, LT-0166

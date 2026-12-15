# Türetme turu · turetme-2026-12-15-1958

214 lemmadan 13179 zincir adayı · 120 tanesi Lean'de denendi · **44** kütüphanesiz kanıtlandı · **76** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 175 aday ağaçta zaten olduğu için Lean'e gönderilmedi (atomlu-sınıf 143, bir-adım 10, sınır-koruması 1, örnek 21).

- 2 lemmalık zincir: 51 denendi, 29 yalnızca kütüphaneyle
- 3 lemmalık zincir: 49 denendi, 45 yalnızca kütüphaneyle
- 4 lemmalık zincir: 17 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 3 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0238** `(Nat.gcd x (Nat.minFac (x + y))) = (Nat.minFac (Nat.gcd y (Nat.minFac (x + y))))` ← LT-0186, LT-0183
- **LT-0239** `(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (x * (x % (x + y))))` ← LT-0062, LT-0176

# Türetme turu · turetme-2026-12-16-1434

221 lemmadan 13200 zincir adayı · 120 tanesi Lean'de denendi · **51** kütüphanesiz kanıtlandı · **69** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 176 aday ağaçta zaten olduğu için Lean'e gönderilmedi (atomlu-sınıf 144, bir-adım 11, örnek 21).

- 2 lemmalık zincir: 46 denendi, 25 yalnızca kütüphaneyle
- 3 lemmalık zincir: 54 denendi, 42 yalnızca kütüphaneyle
- 4 lemmalık zincir: 17 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 3 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0245** `(Nat.gcd (x + y) (x * ((x + y) + z))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) z)))` ← LT-0067, LT-0220
- **LT-0246** `(Nat.gcd (x + y) (y * z)) = (Nat.gcd (x + y) (x * (z % (x + y))))` ← LT-0062, LT-0166

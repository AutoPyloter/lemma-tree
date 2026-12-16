# Türetme turu · turetme-2026-12-16-0901

220 lemmadan 13203 zincir adayı · 120 tanesi Lean'de denendi · **52** kütüphanesiz kanıtlandı · **68** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 191 aday ağaçta zaten olduğu için Lean'e gönderilmedi (atomlu-sınıf 152, bir-adım 13, örnek 26).

- 2 lemmalık zincir: 51 denendi, 29 yalnızca kütüphaneyle
- 3 lemmalık zincir: 49 denendi, 37 yalnızca kütüphaneyle
- 4 lemmalık zincir: 17 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 3 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0244** `(Nat.minFac ((x * y) * (Nat.gcd z (Nat.minFac (x * y))))) = (Nat.minFac (Nat.lcm x y))` ← LT-0182, LT-0194

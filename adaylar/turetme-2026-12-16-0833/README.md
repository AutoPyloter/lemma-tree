# Türetme turu · turetme-2026-12-16-0833

219 lemmadan 13204 zincir adayı · 120 tanesi Lean'de denendi · **55** kütüphanesiz kanıtlandı · **65** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 177 aday ağaçta zaten olduğu için Lean'e gönderilmedi (atomlu-sınıf 147, bir-adım 8, örnek 22).

- 2 lemmalık zincir: 50 denendi, 31 yalnızca kütüphaneyle
- 3 lemmalık zincir: 50 denendi, 32 yalnızca kütüphaneyle
- 4 lemmalık zincir: 17 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 3 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0243** `(Nat.gcd (x + y) (y * y)) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))` ← LT-0067, LT-0164

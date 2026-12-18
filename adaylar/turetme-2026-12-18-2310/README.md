# Türetme turu · turetme-2026-12-18-2310

233 lemmadan 13458 zincir adayı · 120 tanesi Lean'de denendi · **15** kütüphanesiz kanıtlandı · **105** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 233 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 42, bir-adım 3, tekrar 176, örnek 12).

- 2 lemmalık zincir: 72 denendi, 61 yalnızca kütüphaneyle
- 3 lemmalık zincir: 46 denendi, 42 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0257** `(Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (Nat.lcm x y))` ← LT-0181, LT-0194

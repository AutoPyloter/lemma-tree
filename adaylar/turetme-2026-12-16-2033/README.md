# Türetme turu · turetme-2026-12-16-2033

223 lemmadan 13194 zincir adayı · 120 tanesi Lean'de denendi · **25** kütüphanesiz kanıtlandı · **95** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 221 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 36, bir-adım 4, tekrar 165, örnek 16).

- 2 lemmalık zincir: 75 denendi, 55 yalnızca kütüphaneyle
- 3 lemmalık zincir: 43 denendi, 38 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0247** `(Nat.minFac ((x * y) * (Nat.gcd (x * y) y))) = (Nat.minFac (x * (Nat.minFac y)))` ← LT-0181, LT-0185

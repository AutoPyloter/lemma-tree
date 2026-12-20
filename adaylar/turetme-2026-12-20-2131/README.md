# Türetme turu · turetme-2026-12-20-2131

236 lemmadan 13455 zincir adayı · 120 tanesi Lean'de denendi · **14** kütüphanesiz kanıtlandı · **106** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 234 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 47, bir-adım 6, sınır-koruması 1, tekrar 166, örnek 14).

- 2 lemmalık zincir: 66 denendi, 56 yalnızca kütüphaneyle
- 3 lemmalık zincir: 52 denendi, 48 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0260** `(Nat.minFac ((x * y) * (Nat.gcd (x * y) z))) = (Nat.minFac (x * (Nat.minFac y)))` ← LT-0181, LT-0185

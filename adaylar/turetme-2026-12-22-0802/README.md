# Türetme turu · turetme-2026-12-22-0802

239 lemmadan 13462 zincir adayı · 120 tanesi Lean'de denendi · **11** kütüphanesiz kanıtlandı · **109** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 236 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 31, bir-adım 9, tekrar 184, örnek 12).

- 2 lemmalık zincir: 76 denendi, 67 yalnızca kütüphaneyle
- 3 lemmalık zincir: 42 denendi, 40 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0263** `((Nat.gcd x (x - y)) * (Nat.gcd y (y - x))) = ((Nat.gcd x (min x y)) * (Nat.gcd y (min x y)))` ← LT-0225, LT-0262

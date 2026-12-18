# Türetme turu · turetme-2026-12-18-0720

231 lemmadan 13462 zincir adayı · 120 tanesi Lean'de denendi · **25** kütüphanesiz kanıtlandı · **95** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 239 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 38, bir-adım 4, tekrar 184, örnek 13).

- 2 lemmalık zincir: 70 denendi, 50 yalnızca kütüphaneyle
- 3 lemmalık zincir: 48 denendi, 43 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0255** `(Nat.gcd (x + y) (x * x)) = (Nat.gcd (x + y) (y * ((x + y) + y)))` ← LT-0067, LT-0248

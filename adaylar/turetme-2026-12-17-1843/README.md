# Türetme turu · turetme-2026-12-17-1843

226 lemmadan 13192 zincir adayı · 120 tanesi Lean'de denendi · **22** kütüphanesiz kanıtlandı · **98** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 235 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 41, bir-adım 6, tekrar 175, örnek 13).

- 2 lemmalık zincir: 68 denendi, 48 yalnızca kütüphaneyle
- 3 lemmalık zincir: 50 denendi, 48 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0250** `(Nat.gcd (x + y) (x * (x % (x + y)))) = (Nat.gcd (x + y) (y * (y % (x + y))))` ← LT-0226, LT-0229

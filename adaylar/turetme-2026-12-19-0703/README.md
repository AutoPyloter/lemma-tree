# Türetme turu · turetme-2026-12-19-0703

235 lemmadan 13456 zincir adayı · 120 tanesi Lean'de denendi · **9** kütüphanesiz kanıtlandı · **111** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 237 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 34, bir-adım 7, tekrar 186, örnek 10).

- 2 lemmalık zincir: 69 denendi, 64 yalnızca kütüphaneyle
- 3 lemmalık zincir: 49 denendi, 45 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0259** `(Nat.gcd (x + y) (x * (x % (x + y)))) = (Nat.gcd (x + y) (y * (y % (x + y))))` ← LT-0226, LT-0229

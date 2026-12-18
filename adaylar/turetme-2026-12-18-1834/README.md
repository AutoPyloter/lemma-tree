# Türetme turu · turetme-2026-12-18-1834

232 lemmadan 13461 zincir adayı · 120 tanesi Lean'de denendi · **12** kütüphanesiz kanıtlandı · **108** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 237 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 42, bir-adım 5, tekrar 181, örnek 9).

- 2 lemmalık zincir: 72 denendi, 63 yalnızca kütüphaneyle
- 3 lemmalık zincir: 46 denendi, 43 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0256** `(Nat.gcd (x + y) (y * z)) = (Nat.gcd (x + y) (x * ((x + y) + z)))` ← LT-0062, LT-0067

# Türetme turu · turetme-2026-12-17-0304

224 lemmadan 13194 zincir adayı · 120 tanesi Lean'de denendi · **23** kütüphanesiz kanıtlandı · **97** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 238 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 42, bir-adım 9, tekrar 172, örnek 15).

- 2 lemmalık zincir: 73 denendi, 53 yalnızca kütüphaneyle
- 3 lemmalık zincir: 45 denendi, 42 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0248** `(Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * ((x + y) + y)))` ← LT-0240, LT-0164
- **LT-0249** `(Nat.gcd (x + y) (y * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) y)))` ← LT-0067, LT-0165

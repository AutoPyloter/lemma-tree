# Türetme turu · turetme-2026-12-17-2203

230 lemmadan 13463 zincir adayı · 120 tanesi Lean'de denendi · **22** kütüphanesiz kanıtlandı · **98** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 230 aday ağaçta zaten olduğu ya da önceki bir turda kolay çıktığı için Lean'e gönderilmedi (atomlu-sınıf 42, bir-adım 5, tekrar 173, örnek 10).

- 2 lemmalık zincir: 65 denendi, 46 yalnızca kütüphaneyle
- 3 lemmalık zincir: 53 denendi, 50 yalnızca kütüphaneyle
- 4 lemmalık zincir: 2 denendi, 2 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0254** `(Nat.minFac ((x * y) * (Nat.gcd z (Nat.minFac (x * y))))) = (Nat.minFac (x * (Nat.minFac y)))` ← LT-0182, LT-0185

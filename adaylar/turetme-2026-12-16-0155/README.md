# Türetme turu · turetme-2026-12-16-0155

216 lemmadan 13207 zincir adayı · 120 tanesi Lean'de denendi · **50** kütüphanesiz kanıtlandı · **70** yalnızca kütüphaneyle kanıtlandı

Ağaç yenilik testi: 181 aday ağaçta zaten olduğu için Lean'e gönderilmedi (atomlu-sınıf 144, bir-adım 15, sınır-koruması 1, örnek 21).

- 2 lemmalık zincir: 49 denendi, 26 yalnızca kütüphaneyle
- 3 lemmalık zincir: 51 denendi, 42 yalnızca kütüphaneyle
- 4 lemmalık zincir: 17 denendi, 2 yalnızca kütüphaneyle
- 5 lemmalık zincir: 3 denendi, 0 yalnızca kütüphaneyle

## Kütüphaneye eklenenler

- **LT-0240** `(Nat.gcd (x + y) (x * ((x + y) + x))) = (Nat.gcd (x + y) (y * (Nat.gcd (x + y) x)))` ← LT-0067, LT-0220

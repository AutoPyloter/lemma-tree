# 🔍 Keşif Motoru v2

QuickSpec tarzı, kontrollü özdeşlik keşfi. Doğal sayılar üzerinde seçilen işlemlerle tüm küçük terimleri üretir, eşit olanları bulur ve daha önce bulunanlardan **türetilebilenleri budar**. Geriye sadece "yeni" yasalar kalır.

## Patlamayı nasıl kontrol ediyor?

| Katman | Ne yapar | Örnek (`+ − max min`, boyut ≤ 7) |
|---|---|---|
| Boyut sınırı | Sadece 7 düğüme kadar terim | 84.036 terim |
| Sayısal test | 364 girdide (tüm küçük kenar durumları dahil) hesaplar; farklı çıkanlar elenir | 287 milyon ham eşit çift |
| Eşlik kapanışı | Önceki yasalardan türetilebilen aday atılır | **130 yasa** |

Günlük hat ayrıca her adayı **100.000 rastgele girdide** yeniden test eder (`heavy_check`); 300 girdide tesadüfen tutan yanlış adaylar (ör. `φ(min(φx, φy)) = min(φφx, φφy)`, x=17, y=19'da bozulur) burada elenir.

Sonra her yasa Lean'de kanıtlanır (ör. `by omega`); sayısal test sadece eleme içindir, kanıt değildir.

## v2: Kütüphaneyi bilen motor

`run(..., known=[(sol, sağ), ...])` ile kütüphanedeki eşitlikler budamaya katılır. Her bilinen yasa, kendi boyutundaki adaylardan hemen önce "kabul edilmiş" sayılır ve örneklenir; böylece motor kütüphanede zaten olanı ve ondan türetilebileni bir daha önermez. `scripts/gunluk.py` bunu otomatik yapar (kütüphane + Lean'in daha önce kanıtladığı adaylar).

Örnek (`+ − max min`, boyut ≤ 7): v1 130 yasa, v2 103 yasa; 27 yasa kütüphaneden türetilebildiği için elendi.

## Kullanım

```bash
pip install numpy z3-solver
python kesif/kesif.py                                  # + - max min, boyut 7
python kesif/kesif.py --ops + "*" max --sabitler 0 1   # çarpma ve 1 sabitiyle
python kesif/kesif.py --z3 --json bulgular.json --lean Bulgular.lean
```

| Seçenek | Anlamı |
|---|---|
| `--ops` | `+ - max min * gcd lcm % phi` içinden işlemler (`-` kesik çıkarma; `phi` = Euler totient φ(n), Lean'de `Nat.totient`; `gcd`/`lcm` = EBOB/EKOK, Lean'de `Nat.gcd`/`Nat.lcm`; `%` mod, Lean'deki gibi `x % 0 = x`) |
| `--sabitler` | Terimlere girecek sabitler (varsayılan `0`) |
| `--boyut` | En büyük terim boyutu (5 hızlı, 7 dakikalar; 9 çok büyük) |
| `--z3` | Her yasayı z3 ile doğrula (çarpmada zaman aşımı olabilir) |

## Geliştirme fikirleri

Yeni işlem (`gcd`, `/`, `%`), yeni tür (`Int`), kütüphanedeki lemmaları budamaya katma (motor v2). Bkz. [YOL_HARITASI.md](../YOL_HARITASI.md).

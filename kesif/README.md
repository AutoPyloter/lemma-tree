# 🔍 Keşif Motoru v1

QuickSpec tarzı, kontrollü özdeşlik keşfi. Doğal sayılar üzerinde seçilen işlemlerle tüm küçük terimleri üretir, eşit olanları bulur ve daha önce bulunanlardan **türetilebilenleri budar**. Geriye sadece "yeni" yasalar kalır.

## Patlamayı nasıl kontrol ediyor?

| Katman | Ne yapar | Örnek (`+ − max min`, boyut ≤ 7) |
|---|---|---|
| Boyut sınırı | Sadece 7 düğüme kadar terim | 84.036 terim |
| Sayısal test | 364 girdide (tüm küçük kenar durumları dahil) hesaplar; farklı çıkanlar elenir | 287 milyon ham eşit çift |
| Eşlik kapanışı | Önceki yasalardan türetilebilen aday atılır | **130 yasa** |

Sonra her yasa Lean'de kanıtlanır (ör. `by omega`); sayısal test sadece eleme içindir, kanıt değildir.

## Kullanım

```bash
pip install numpy z3-solver
python kesif/kesif.py                                  # + - max min, boyut 7
python kesif/kesif.py --ops + "*" max --sabitler 0 1   # çarpma ve 1 sabitiyle
python kesif/kesif.py --z3 --json bulgular.json --lean Bulgular.lean
```

| Seçenek | Anlamı |
|---|---|
| `--ops` | `+ - max min *` içinden işlemler (`-` kesik çıkarma: negatife inmez) |
| `--sabitler` | Terimlere girecek sabitler (varsayılan `0`) |
| `--boyut` | En büyük terim boyutu (5 hızlı, 7 dakikalar; 9 çok büyük) |
| `--z3` | Her yasayı z3 ile doğrula (çarpmada zaman aşımı olabilir) |

## Geliştirme fikirleri

Yeni işlem (`gcd`, `/`, `%`), yeni tür (`Int`), kütüphanedeki lemmaları budamaya katma (motor v2). Bkz. [YOL_HARITASI.md](../YOL_HARITASI.md).

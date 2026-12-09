# Açık Varsayımlar

> Otomatik üretilir. Keşif motorunun bulduğu, **100.000 rastgele girdide hiç karşı örneği çıkmayan** ama Lean'in hazır taktiklerinin henüz kanıtlayamadığı özdeşlikler.

Bunlar **doğru olduğu kanıtlanmamış** tahminlerdir. Birini kanıtlarsan `python scripts/lt.py yeni ...` ile kütüphaneye ekle; yanlış olduğunu gösteren bir karşı örnek bulursan issue aç. İkisi de değerli katkıdır.

Toplam: **46**

| Özdeşlik (Lean) | İlk görüldüğü oturum |
|---|---|
| `Nat.gcd (min x y) (min x z) = min x (Nat.gcd (min x y) (min x z))` | [2026-12-09-colab1](../adaylar/2026-12-09-colab1/README.md) |
| `Nat.gcd x (min x (min y (Nat.gcd x z))) = min x (Nat.gcd x (min y (Nat.gcd x z)))` | [2026-12-09-colab1](../adaylar/2026-12-09-colab1/README.md) |
| `Nat.gcd x (min y (Nat.gcd y z)) = Nat.gcd x (min y (Nat.gcd x (Nat.gcd y z)))` | [2026-12-09-colab1](../adaylar/2026-12-09-colab1/README.md) |
| `min x (Nat.gcd x (Nat.gcd y (min x z))) = Nat.gcd (min x z) (min x (Nat.gcd x y))` | [2026-12-09-colab1](../adaylar/2026-12-09-colab1/README.md) |
| `min x (Nat.gcd x (Nat.gcd y z)) = min x (Nat.gcd y (min x (Nat.gcd x z)))` | [2026-12-09-colab1](../adaylar/2026-12-09-colab1/README.md) |
| `min x (Nat.gcd x y) = Nat.gcd (min x y) (min x (Nat.gcd x y))` | [2026-12-09-colab1](../adaylar/2026-12-09-colab1/README.md) |
| `min x (Nat.gcd x y) = Nat.gcd x (min x (Nat.gcd y (min x y)))` | [2026-12-09-colab1](../adaylar/2026-12-09-colab1/README.md) |
| `min x (Nat.gcd x y) = Nat.gcd x (min x (min y (Nat.gcd x y)))` | [2026-12-09-colab1](../adaylar/2026-12-09-colab1/README.md) |
| `min x (Nat.gcd x y) = min (Nat.gcd x y) (Nat.gcd x (min x y))` | [2026-12-09-colab1](../adaylar/2026-12-09-colab1/README.md) |
| `max x y * max x z = max x (max x y * max x z)` | [2026-12-09-colab2](../adaylar/2026-12-09-colab2/README.md) |
| `x * (x * (x * y)) = x * max y (x * (x * y))` | [2026-12-09-colab2](../adaylar/2026-12-09-colab2/README.md) |
| `x * (x * (y * y)) = x * max y (x * (y * y))` | [2026-12-09-colab2](../adaylar/2026-12-09-colab2/README.md) |
| `x * (x * max x y) = max x (x * (x * max x y))` | [2026-12-09-colab2](../adaylar/2026-12-09-colab2/README.md) |
| `x * (x * max y z) = x * max y (x * max y z)` | [2026-12-09-colab2](../adaylar/2026-12-09-colab2/README.md) |
| `x * (y * max x z) = x * max y (y * max x z)` | [2026-12-09-colab2](../adaylar/2026-12-09-colab2/README.md) |
| `x * max y (x * x) = max x (x * max y (x * x))` | [2026-12-09-colab2](../adaylar/2026-12-09-colab2/README.md) |
| `x * max y (z * max y z) = max y z * max x (x * z)` | [2026-12-09-colab2](../adaylar/2026-12-09-colab2/README.md) |
| `1 + 1 = Nat.gcd (x + x) (1 + 1)` | [2026-12-09-gcd1](../adaylar/2026-12-09-gcd1/README.md) |
| `Nat.gcd (x + x) (y + y) = Nat.gcd x y + Nat.gcd x y` | [2026-12-09-gcd1](../adaylar/2026-12-09-gcd1/README.md) |
| `Nat.gcd x (1 + 1) = Nat.gcd (x * x) (1 + 1)` | [2026-12-09-gcd1](../adaylar/2026-12-09-gcd1/README.md) |
| `x * Nat.gcd y (1 + 1) = Nat.gcd (x + x) (x * y)` | [2026-12-09-gcd1](../adaylar/2026-12-09-gcd1/README.md) |
| `x = Nat.gcd x (y * (x * z))` | [2026-12-09-gcd1](../adaylar/2026-12-09-gcd1/README.md) |
| `Nat.gcd x (y + (1 - x)) = Nat.gcd x y + (1 - x)` | [2026-12-09-gcd2](../adaylar/2026-12-09-gcd2/README.md) |
| `Nat.gcd x y - (x + z) = Nat.gcd x (y - z) - x` | [2026-12-09-gcd2](../adaylar/2026-12-09-gcd2/README.md) |
| `x + (1 - (x + y)) = Nat.gcd x (1 - (x + y))` | [2026-12-09-gcd2](../adaylar/2026-12-09-gcd2/README.md) |
| `x + (Nat.gcd x y - x) = Nat.gcd x (Nat.gcd x y - x)` | [2026-12-09-gcd2](../adaylar/2026-12-09-gcd2/README.md) |
| `x + (x - Nat.gcd x y) = (x + x) - Nat.gcd x y` | [2026-12-09-gcd2](../adaylar/2026-12-09-gcd2/README.md) |
| `x + Nat.gcd y (1 - x) = Nat.gcd (x + y) (1 - x)` | [2026-12-09-gcd2](../adaylar/2026-12-09-gcd2/README.md) |
| `x - (x - Nat.gcd x y) = Nat.gcd x (x - Nat.gcd x y)` | [2026-12-09-gcd2](../adaylar/2026-12-09-gcd2/README.md) |
| `x - Nat.gcd x (1 - y) = Nat.gcd x y - (y + 1)` | [2026-12-09-gcd2](../adaylar/2026-12-09-gcd2/README.md) |
| `x - Nat.gcd x (x - y) = x - Nat.gcd y (x - y)` | [2026-12-09-gcd2](../adaylar/2026-12-09-gcd2/README.md) |
| `Nat.gcd x (max x (max y 1)) = max 1 (Nat.gcd x (max x y))` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `Nat.gcd x (max y (min x 1)) = min (Nat.gcd x y) (max y 1)` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `Nat.gcd x (min x (min y 1)) = min x (Nat.gcd x (min y 1))` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `Nat.gcd x (min x y) = min x (Nat.gcd x (min x y))` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `Nat.gcd x (min x y) = min x (Nat.gcd y (max x y))` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `max 1 (Nat.gcd x (min x y)) = Nat.gcd (min x y) (max x 1)` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `max 1 (Nat.gcd x (min y 1)) = Nat.gcd (max x 1) (min y 1)` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `max x (Nat.gcd x (max y 1)) = max x (max 1 (Nat.gcd x y))` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `max x (Nat.gcd x (min y z)) = max x (min y (Nat.gcd x z))` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `max x (Nat.gcd x y) = max x (Nat.gcd x (max x y))` | [2026-12-09-gcd3](../adaylar/2026-12-09-gcd3/README.md) |
| `min x (Nat.gcd x y) = Nat.gcd x (min y (x * y))` | [2026-12-09-gcd4](../adaylar/2026-12-09-gcd4/README.md) |
| `min x (Nat.gcd x y) = Nat.gcd x y * min x 1` | [2026-12-09-gcd4](../adaylar/2026-12-09-gcd4/README.md) |
| `min x (Nat.gcd x y) = min (x * x) (Nat.gcd x y)` | [2026-12-09-gcd4](../adaylar/2026-12-09-gcd4/README.md) |
| `min x (min y (Nat.gcd x y)) = min (x * y) (Nat.gcd x y)` | [2026-12-09-gcd4](../adaylar/2026-12-09-gcd4/README.md) |
| `x * Nat.gcd x y = x * min x (Nat.gcd x y)` | [2026-12-09-gcd4](../adaylar/2026-12-09-gcd4/README.md) |

# Varsayım denemesi · varsayim-2026-12-16-1826

Taktik sürümü `v4-2026-12-16` · 276 açık varsayım · 60 denendi · **30 kanıtlandı** · 216 sonraki turlara kaldı

Kanıtlayan taktikler: v3-g_all 3, v3-lt_split 1, v3-split_g 7, v4-ebob 18, v4-sub_mul_split 1

| Özdeşlik | Taktik | Mathlib |
|---|---|---|
| `min (x + y) (Nat.gcd x z) = min (max x y) (Nat.gcd x z)` | v4-ebob | yok |
| `max x (Nat.gcd x y) = max x (Nat.gcd y (min x y))` | v4-ebob | yok |
| `max x (Nat.gcd x y) = max x (min y (Nat.gcd x y))` | v4-ebob | yok |
| `Nat.gcd x y = min (max x y) (Nat.gcd x y)` | v4-ebob | yok |
| `x % y = max x (Nat.gcd x y) % y` | v4-ebob | yok |
| `min x (Nat.gcd x (Nat.gcd y (min x z))) = Nat.gcd (min x z) (min x (Nat.gcd x y))` | v4-ebob | yok |
| `Nat.gcd x (min x (min y (Nat.gcd x z))) = min x (Nat.gcd x (min y (Nat.gcd x z)))` | v4-ebob | yok |
| `min x (Nat.gcd x (Nat.gcd y z)) = min x (Nat.gcd y (min x (Nat.gcd x z)))` | v4-ebob | yok |
| `Nat.gcd x (min y (Nat.gcd y z)) = Nat.gcd x (min y (Nat.gcd x (Nat.gcd y z)))` | v4-ebob | yok |
| `1 + 1 = Nat.gcd (x + x) (1 + 1)` | v3-g_all | yok |
| `x - (x - Nat.gcd x y) = Nat.gcd x (x - Nat.gcd x y)` | v3-g_all | yok |
| `x * (y * max x z) = x * max y (y * max x z)` | v3-split_g | yok |
| `x * max y (x * x) = max x (x * max y (x * x))` | v3-split_g | taranmadı |
| `Nat.gcd x (y + (1 - x)) = Nat.gcd x y + (1 - x)` | v3-lt_split | taranmadı |
| `x * max y (z * max y z) = max y z * max x (x * z)` | v4-sub_mul_split | taranmadı |
| `Nat.gcd (min x y) (min x z) = min x (Nat.gcd (min x y) (min x z))` | v4-ebob | taranmadı |
| `min x (Nat.gcd x y) = Nat.gcd x (min x (Nat.gcd y (min x y)))` | v4-ebob | taranmadı |
| `min x (Nat.gcd x y) = Nat.gcd x (min x (min y (Nat.gcd x y)))` | v4-ebob | taranmadı |
| `min x (Nat.gcd x y) = Nat.gcd (min x y) (min x (Nat.gcd x y))` | v4-ebob | taranmadı |
| `min x (Nat.gcd x y) = min (Nat.gcd x y) (Nat.gcd x (min x y))` | v4-ebob | taranmadı |
| `Nat.gcd x y - (x + z) = Nat.gcd x (y - z) - x` | v4-ebob | taranmadı |
| `x + (x - Nat.gcd x y) = (x + x) - Nat.gcd x y` | v4-ebob | taranmadı |
| `max 1 (Nat.gcd x (min x y)) = Nat.gcd (min x y) (max x 1)` | v3-g_all | taranmadı |
| `Nat.gcd x (max x (max y 1)) = max 1 (Nat.gcd x (max x y))` | v3-split_g | taranmadı |
| `max x (Nat.gcd x (max y 1)) = max x (max 1 (Nat.gcd x y))` | v3-split_g | taranmadı |
| `Nat.gcd x (min x (min y 1)) = min x (Nat.gcd x (min y 1))` | v3-split_g | taranmadı |
| `Nat.gcd x (max y (min x 1)) = min (Nat.gcd x y) (max y 1)` | v3-split_g | taranmadı |
| `max 1 (Nat.gcd x (min y 1)) = Nat.gcd (max x 1) (min y 1)` | v3-split_g | taranmadı |
| `max x (Nat.gcd x (min y z)) = max x (min y (Nat.gcd x z))` | v4-ebob | taranmadı |
| `Nat.gcd x (min x y) = min x (Nat.gcd x (min x y))` | v4-ebob | taranmadı |

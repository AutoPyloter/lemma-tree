# Varsayım denemesi · varsayim-2026-12-17-0458

Taktik sürümü `v4-2026-12-16` · 254 açık varsayım · 224 denendi · **40 kanıtlandı** · 0 sonraki turlara kaldı

Kanıtlayan taktikler: case_bash 1, v3-g_all 2, v3-minmax 1, v3-split_g 3, v4-ebob 29, v4-sub_mul 4

| Özdeşlik | Taktik | Mathlib |
|---|---|---|
| `x * Nat.gcd x y = x * Nat.gcd y (max x 1)` | v3-g_all | yok |
| `Nat.gcd x (min x y) = min x (Nat.gcd y (max x y))` | v4-ebob | yok |
| `max x (Nat.gcd x y) = max x (Nat.gcd x (max x y))` | v4-ebob | yok |
| `min x (min y (Nat.gcd x y)) = min (x * y) (Nat.gcd x y)` | v4-ebob | yok |
| `min x (Nat.gcd x y) = Nat.gcd x y * min x 1` | v4-ebob | yok |
| `x * Nat.gcd x y = x * min x (Nat.gcd x y)` | v4-ebob | yok |
| `min x (Nat.gcd x y - z) = min x (Nat.gcd x y) - z` | v4-ebob | yok |
| `min x (Nat.gcd y z - y) = min z (Nat.gcd x y - y)` | v4-ebob | yok |
| `min x (Nat.gcd y z - y) = min x (Nat.gcd y z) - y` | v4-ebob | yok |
| `min x (Nat.gcd y z - y) = Nat.gcd y (min x z) - y` | v4-ebob | yok |
| `Nat.gcd x (y - z) - x = (Nat.gcd x y - x) - z` | v4-ebob | yok |
| `Nat.gcd x (x - y) = min x (Nat.gcd x (x - y))` | v4-ebob | yok |
| `Nat.gcd x y - x = min y (Nat.gcd x y - x)` | v4-ebob | taranmadı |
| `Nat.gcd x y - x = Nat.gcd x (y - x) - x` | v4-ebob | taranmadı |
| `Nat.gcd x y - x = Nat.gcd y (min x y) - x` | v4-ebob | taranmadı |
| `x * x = x * max x (Nat.gcd x y)` | v4-ebob | taranmadı |
| `max x 1 = max x (Nat.gcd y (max x 1))` | v4-ebob | taranmadı |
| `min x 1 = min x (Nat.gcd y (min x 1))` | v3-split_g | taranmadı |
| `x * (y - z) = (x * y) - (x * z)` | v4-sub_mul | taranmadı |
| `(x * x) - (y * y) = (x + y) * (x - y)` | v4-sub_mul | taranmadı |
| `Nat.gcd x (min x (1 + 1)) = min x (Nat.gcd x (1 + 1))` | v4-ebob | taranmadı |
| `min x (Nat.gcd x y) = min (x + x) (Nat.gcd x y)` | v4-ebob | taranmadı |
| `Nat.gcd x y = min (x + y) (Nat.gcd x y)` | v4-ebob | taranmadı |
| `max 1 (Nat.gcd x (x - y)) = Nat.gcd (x - y) (max x 1)` | v3-g_all | taranmadı |
| `x * max x y = max x (x * max x y)` | v3-split_g | taranmadı |
| `max 1 (Nat.gcd x (1 - y)) = Nat.gcd (max x 1) (1 - y)` | v3-split_g | taranmadı |
| `max (x - y) (1 - x) = Nat.gcd (x - y) (1 - x)` | v3-minmax | taranmadı |
| `x + max x (Nat.gcd x y) = max (x + x) (Nat.gcd x y)` | v4-ebob | taranmadı |
| `x + y = max (x + y) (Nat.gcd x y)` | v4-ebob | taranmadı |
| `max x y = max x (Nat.gcd y (max x y))` | v4-ebob | taranmadı |
| `max x y = max x (max y (Nat.gcd x y))` | v4-ebob | taranmadı |
| `1 = Nat.gcd (Nat.gcd x y) (x + 1)` | v4-ebob | taranmadı |
| `max x (Nat.gcd x (y - z)) = max x (Nat.gcd x y - z)` | v4-ebob | taranmadı |
| `Nat.gcd x y - max x z = Nat.gcd x (y - z) - x` | v4-ebob | taranmadı |
| `Nat.gcd x y - max x z = (Nat.gcd x y - x) - z` | v4-ebob | taranmadı |
| `1 - (x - (x - y)) = Nat.gcd (1 - x) (1 - y)` | v4-ebob | taranmadı |
| `x * (y - (y * z)) = y * (x - (x * z))` | v4-sub_mul | taranmadı |
| `x * ((y * z) - y) = y * ((x * z) - x)` | v4-sub_mul | taranmadı |
| `x * y = Nat.lcm x (max y (x * y))` | case_bash | taranmadı |
| `Nat.lcm x y = Nat.gcd (x * y) (Nat.lcm x y)` | v4-ebob | taranmadı |

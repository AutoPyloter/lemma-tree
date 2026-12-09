# Toplam (Σ) motoru · ilk tur (10 Aralık 2026)

`python3 kesif/toplam.py --N 60 --boyut 6 --gboyut 5 --kontrol 1500` — f terimleri boyut ≤ 6, ilişkiler n ≤ 60'ta bulunup n ≤ 1500'e kadar doğrudan sınandı. Henüz hiçbiri Lean'de kanıtlı değil.

## Motorun kendi başına yeniden bulduğu klasik sonuçlar

- **Pillai özdeşliği:** `Σ_{k≤n} ebob(n,k) = Σ_{d|n} d·φ(n/d)` (OEIS A018804)
- **φ * φ Dirichlet konvolüsyonu:** `Σ_{k≤n} φ(ebob(n,k)) = Σ_{d|n} φ(d)·φ(n/d)`
- **Gauss:** `Σ_{d|n} (φ(d) + φ(n/d)) = 2n` ve türevleri (`Σ_{d|n} (φ(d)−1) = n − τ(n)` …)
- **Cesàro ailesi:** k yalnızca ebob(n,k) içinde geçen her toplam için `Σ_k F(ebob(n,k)) = Σ_{d|n} φ(d)·F(n/d)` (tek örnek dışında elendi)

## Daha az bilinen görünenler (kanıt ve literatür kontrolü bekliyor)

- `Σ_{k≤n} minFac(ebob(n,k)) = Σ_{d|n} φ(d)·minFac(n/d)` (Cesàro'nun minFac örneği)
- `Σ_{d|n} ekok(2, φ(d)) = n + ebob(n, 2)`
- `Σ_{d|n} (d + ekok(d, 2)) = σ(2n)`
- `Σ_{d|n} (1 + d mod 2) = τ(2n)`
- `Σ_{d|n} minFac(minFac(d) − 1) = τ(2n)`

## Tüm adaylar

- [Σk=Σd] `Σ_{k≤n} (ebob n k) = Σ_{d|n} (d * φ(e))`
- [Σk=Σd] `Σ_{k≤n} (2 % minFac(k)) = Σ_{d|n} φ((ekok d (2 % d)))`
- [Σk=Σd] `Σ_{k≤n} (min 1 (k - φ(n))) = Σ_{d|n} φ((d % n))`
- [Σk=Σd] `Σ_{k≤n} (k % (ebob n 2)) = Σ_{d|n} φ((d % (e % 2)))`
- [Σk=Σd] `Σ_{k≤n} (2 % (k % 2)) = Σ_{d|n} (ekok 2 (φ(d) % d))`
- [Σk=Σd] `Σ_{k≤n} (ebob k (ebob n 2)) = Σ_{d|n} (φ(d) * (ebob e 2))`
- [Σk=Σd] `Σ_{k≤n} (ebob n (k + k)) = Σ_{d|n} (d * φ((e + e)))`
- [Σk=Σd] `Σ_{k≤n} ((ebob n k) % k) = Σ_{d|n} (d * (φ(e) - 1))`
- [Σk=Σd] `Σ_{k≤n} φ((ebob n (k + 1))) = Σ_{d|n} (φ(d) * φ(e))`
- [Σk=Σd] `Σ_{k≤n} minFac((ebob n (k + 1))) = Σ_{d|n} (φ(d) * minFac(e))`
- [Σk=Σd] `Σ_{k≤n} (1 % (k - φ(n))) = Σ_{d|n} (φ(d) % (d % n))`
- [kapalı] `Σ_{d|n} (d % n) = (σ(n) - n)`
- [kapalı] `Σ_{d|n} (φ(d) % d) = (n - 1)`
- [kapalı] `Σ_{k≤n} (k + (k % n)) = (n * n)`
- [kapalı] `Σ_{d|n} φ((d % n)) = (n - φ(n))`
- [kapalı] `Σ_{d|n} (d + φ(d)) = (n + σ(n))`
- [kapalı] `Σ_{d|n} (φ(d) % n) = (n % σ(n))`
- [kapalı] `Σ_{d|n} (φ(d) + φ(e)) = (n + n)`
- [kapalı] `Σ_{d|n} (φ(d) + (d % n)) = σ(n)`
- [kapalı] `Σ_{k≤n} (2 % minFac(k)) = (n - (ebob n 2))`
- [kapalı] `Σ_{k≤n} (min 1 (n % k)) = (n - τ(n))`
- [kapalı] `Σ_{k≤n} (min 1 (minFac(n) % k)) = (n - 2)`
- [kapalı] `Σ_{d|n} (ekok 2 φ(d)) = (n + (ebob n 2))`
- [kapalı] `Σ_{d|n} minFac((minFac(d) - 1)) = τ((n + n))`
- [kapalı] `Σ_{d|n} (d + (ekok d 2)) = σ((n + n))`
- [kapalı] `Σ_{d|n} (φ(d) + (2 - d)) = (n + 1)`
- [kapalı] `Σ_{k≤n} (2 % (k % 2)) = (n - (n % 2))`
- [kapalı] `Σ_{k≤n} φ((2 - (k - 2))) = (min n σ(2))`
- [kapalı] `Σ_{k≤n} minFac((min 1 (n % k))) = (n + τ(n))`
- [kapalı] `Σ_{k≤n} (min 1 (k - φ(n))) = (n - φ(n))`
- [kapalı] `Σ_{k≤n} (min 1 (k - minFac(n))) = (n - minFac(n))`
- [kapalı] `Σ_{k≤n} (min 1 (φ(n) - k)) = (φ(n) - 1)`
- [kapalı] `Σ_{k≤n} (min 1 (minFac(n) - k)) = (minFac(n) - 1)`
- [kapalı] `Σ_{d|n} φ((ekok d (2 % d))) = (n - (ebob n 2))`
- [kapalı] `Σ_{d|n} (ekok 2 (φ(d) % d)) = (n - (n % 2))`
- [kapalı] `Σ_{k≤n} φ((2 % (k - 1))) = (max 1 (n - 2))`
- [kapalı] `Σ_{k≤n} (1 % (k - φ(n))) = (1 + (n - 2))`
- [kapalı] `Σ_{d|n} (φ(d) % (d % n)) = (1 + (n - 2))`
- [kapalı] `Σ_{k≤n} (min 1 (φ(n) % k)) = (n - τ(φ(n)))`
- [kapalı] `Σ_{k≤n} (φ((k - 1)) % 2) = (min 2 (n - 1))`
- [kapalı] `Σ_{k≤n} (φ((k - 2)) % 2) = (min 2 (n - 2))`
- [kapalı] `Σ_{d|n} φ((d * (n % 2))) = (n * (n % 2))`
- [kapalı] `Σ_{d|n} φ((d % (n % 2))) = (n % (n % 2))`
- [kapalı] `Σ_{d|n} (min d (n - φ(d))) = (σ(n) - φ(n))`
- [kapalı] `Σ_{d|n} (min d (n - minFac(d))) = (σ(n) - minFac(n))`
- [kapalı] `Σ_{d|n} (max 2 (n * φ(d))) = (n * (max n 2))`
- [kapalı] `Σ_{d|n} (φ(d) * (min d 2)) = (n + (n - 1))`

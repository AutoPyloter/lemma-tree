# 🌾 Adaylar

Günlük keşif hattının (`scripts/gunluk.py`) çıktıları. **Bu klasör kütüphanenin parçası değildir**; Lean derlemesine girmez.

Her gün için bir klasör:

- `README.md`: özet tablo (Lean ✅/❌, Mathlib taraması)
- `adaylar.json`: makinece okunur liste
- `Adaylar.lean`: Lean'in kanıtladığı adaylar

Beğendiğin adayı kütüphaneye almak için: `python scripts/lt.py terfi <TARİH> <no> ...` (bkz. [CONTRIBUTING.md](../CONTRIBUTING.md)).

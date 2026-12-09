# 🤝 Katkı Rehberi

> *English: fork → `python scripts/lt.py yeni ...` → write the proof → `lake build` + `python scripts/lt.py kontrol` → open a PR. You can also help without Lean: review daily candidates, propose identities in issues, improve the engine or docs.*

Lean bilsen de bilmesen de katkı verebilirsin.

## Lean bilmeden katkı

- **Bir varsayımı çöz:** [docs/VARSAYIMLAR.md](docs/VARSAYIMLAR.md)'deki özdeşlikler 100.000 girdide tutuyor ama henüz kanıtlı değil. Kanıtla (Lean ile ya da kâğıt üzerinde; kâğıt kanıtını issue olarak yaz, Lean'e başkası çevirebilir) ya da bir karşı örnek bul.
- **Aday öner:** "Lemma önerisi" issue şablonuyla bir özdeşlik yaz. Kanıtı başkası yapabilir; sen `author` olarak değil, açıklamada "öneren" olarak anılırsın.
- **Günlük adayları incele:** Her gün açılan "Günlük keşif" PR'larına bak; hangi adayların ilginç olduğunu yorumla.
- **Keşif motorunu geliştir:** Yeni işlemler (`gcd`, `/`, `%`), yeni türler (`Int`), daha iyi budama. `kesif/` klasörü saf Python'dur.
- **Belgeleri iyileştir / çevir.**

## Lean ile lemma ekleme (adım adım)

### 0. Kurulum (bir kerelik)

```bash
# elan ile Lean: https://lean-lang.org/install
git clone https://github.com/<senin-adin>/lemma-tree && cd lemma-tree
lake exe cache get
lake build
```

### 1. Şablonu oluştur

```bash
python scripts/lt.py yeni \
  --alan Nat/TSub \
  --ad sub_sub_self_add \
  --baslik "Kısa, anlaşılır bir başlık" \
  --ifade "x - (x - y) + (x - y) = x" \
  --degiskenler "(x y : Nat)" \
  --yazar "Ad Soyad" --github kullanici-adin \
  --yontem elle --etiket tsub
```

Bu komut bir sonraki boş ID'yi alır (`LT-0023` gibi), dosyayı doğru klasöre koyar ve `LemmaTree.lean`'i günceller.

### 2. Kanıtı yaz

Dosyadaki `sorry`'yi kanıtla değiştir. Başka bir Lemma Ağacı lemmasını kullanıyorsan onu içe aktar:

```lean
import LemmaTree.Nat.TSubMaxMin.LT0001
```

ve kanıtta adıyla çağır. **Bu, ağacın dallanmasıdır**: kullandığın lemma 🌱 Tohum'dan 🌿 Dal'a yükselir.

### 3. Denetle

```bash
lake build                       # Lean kanıtı kabul ediyor mu?
python scripts/lt.py kontrol     # kurallar tamam mı?
python scripts/yenilik.py LemmaTree/Nat/TSub/LT0023.lean   # Mathlib'de var mı? (yavaş, isteğe bağlı)
```

### 4. PR aç

PR şablonundaki kontrol listesini doldur. CI aynı denetimleri otomatik yapar. Birleşince katalog ve ağaç kendiliğinden güncellenir.

## Günlük adayı kütüphaneye alma (terfi)

`adaylar/<TARİH>/README.md` içinde "Lean ✅" ve "Mathlib: yok" olan bir adayı beğendiysen:

```bash
python scripts/lt.py terfi 2026-12-09 3 \
  --alan Nat/MinMul --ad min_mul_sub_comm \
  --baslik "..." --yazar "Ad Soyad" --github kullanici-adin
```

Kanıt adaylardan otomatik taşınır. Sonra 3. ve 4. adımlar.

## Kendi keşfini yapmak

```bash
pip install numpy z3-solver
python kesif/kesif.py --ops + max min "*" --sabitler 0 1 --boyut 7 --z3 --json bulgular.json
python kesif/kesif.py --ops + "*" gcd --sabitler 0 1   # EBOB özdeşlikleri
python scripts/gunluk.py --tarih 2026-12-24     # istediğin tarih için "günlük" hattı
python scripts/gunluk.py --oturum b --ops + gcd "*" --sabitler 0 1   # aynı gün ek oturum, işlemleri sen seç
```

## İyi bir lemmanın özellikleri

- **Kısa ifade, şaşırtıcı içerik.** `min x y - (x - z) = min x z - (x - y)` gibi: y ve z'nin yer değiştirmesi sonucu değiştirmiyor.
- **Bir kanıtı kısaltıyor.** "Bu lemma olmadan şu kanıt 12 satır, onunla 3 satır" diyebiliyorsan açıklamaya yaz.
- **Genel.** Aynı şeyi söyleyen daha genel bir lemma varsa onu ekle, özel hali değil.

## Davranış

Herkese saygılı ol: [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

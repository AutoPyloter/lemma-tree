# 🧰 Bakım Günlüğü

> Düzenli bakım turlarının kaydı. Her tur: son turdan beri eklenen adayları inceler, gerçekten yeni
> bilgi taşıyanları kütüphaneye taşır, birkaç türetim ekler, iş akışlarının sağlığını denetler.
> Bir sonraki tur, buradaki **son tarihten** sonra eklenen `adaylar/` klasörlerine bakar.

## 2026-12-10

**İncelenen:** `adaylar/` altındaki tüm oturumlar (ilk bakım turu): 48 oturum, 475 aday. Bunlardan
Lean kanıtlı + Mathlib taraması "yok" olup henüz kütüphanede olmayan 152 aday tek tek değerlendirildi.
Yutma yasaları (`x - y = min x (x - y)` gibi), sabit 1/2 ile yapılmış pozitiflik/uç durum biçimleri,
halka özdeşlikleri ve kütüphanedeki lemmaların değişken değiştirilmiş hâlleri alınmadı.

**Terfi (5):**
- LT-0209 `min (x + y) (z + min x y) = min (x + z) (y + min x z)`: iki yan da üç ikili toplamın minimumu.
- LT-0210 `x + (y - z) = (x + max y z) - z`: `add_tsub_assoc_of_le`'nin koşulsuz biçimi.
- LT-0211 `x + (y - z) = max x ((x + y) - z)`: aynı birleşmenin max biçimi.
- LT-0212 `Nat.gcd x y = Nat.gcd (x + y) (max x y)`: LT-0092'nin max karşılığı.
- LT-0213 `x - (y - z) = min x ((x + z) - y)`: `tsub_tsub_assoc`'un koşulsuz biçimi.

**Türetim (2, `elle-turetim`, `rw` ile):**
- LT-0214 `min x (y - z) = x - ((x + z) - y)`: LT-0213'ten.
- LT-0215 `min x (y - (z - x)) = x - (max x z - y)`: LT-0051'den.

**Depo sağlığı:**
- Günlük keşif ve türetme PR'larının CI çalıştırmaları "failure" görünüyor. Neden: PR açıldığı saniyede
  otomasyon tarafından birleştirilip dalı siliniyor; tetiklenen CI çalıştırması hiç iş başlatamadan
  kapanıyor (0 iş). Kütüphaneye dokunan türetme PR'ları kendi işinde `lake build` ile derlendiği için
  bu kırmızılar gerçek bir derleme hatası değil. Ayrıca GITHUB_TOKEN ile yapılan birleştirmeler main'de
  `push` CI'ını tetiklemiyor; main en son 2026-12-10 11:18'de tam CI'dan geçti.
  Önerilen düzeltme (iş akışı dosyası olduğu için Kurucu onayına bırakıldı): `ci.yml`'de
  `paths-ignore`'a `README.md` eklemek ve main'i günde bir kez derleyen bir `schedule` tetikleyicisi.
- `scripts/gunluk.py`: `order_absorption` filtresi eklendi. Bir yanı öbür yanın en dıştaki `max`/`min`
  işleminin doğrudan argümanı olan yasalar (`x * y = max (min x y) (x * y)` gibi; yalnızca bir
  eşitsizliğin kılığı) artık Lean'e gönderilmiyor. Geçmiş 475 adayın 48'i bu tipteydi.
  gcd/lcm yutmaları bölünebilirlik bilgisi taşıdığı için filtreye girmez.

## 2026-12-12

**İncelenen:** 2026-12-10 bakımından sonra eklenen 13 keşif oturumu (`2026-12-10-9` … `2026-12-11-11`),
27 aday; ayrıca 8 türetme turu klasörü. Lean kanıtlı + Mathlib taraması "yok" olan aday yalnızca 5 idi
ve hiçbiri yeni bilgi taşımadığı için **terfi yapılmadı**:
- `2026-12-10-9` #1, #2 (`min x (max y (φ x)) = max (φ x) (min x y)`): `φ x ≤ x` ile dağılma yasasının örneği.
- `2026-12-11` #2 (`gcd x (x - y) = gcd x (x - (x - y))`): `x - (x - y) = min x y` ile LT-0168'in kılığı.
- `2026-12-11` #3 (`(x - y) - y = x - (y * minFac 0)`): `minFac 0 = 2`; doğrusal, omega kanıtlar.
- `2026-12-11` #6 (`minFac x = minFac (x - (x - minFac x))`): `minFac x ≤ x` (x ≥ 1) yutmasının kılığı.

Kalan 22 adayın çoğu `minFac`/`primeCounting` içeriyor ve otomatik kanıtlanamadı (`taranmadı`).

**Türetim (2, `elle-turetim`, `rw` ile):**
- LT-0224 `gcd x (x - y) * gcd x (y - x) = x * gcd x y`: LT-0168 ve LT-0195'ten.
- LT-0225 `gcd x (x - y) * gcd y (y - x) = gcd x y * min x y`: LT-0168'in iki örneğinden.
LT-0168 ve LT-0195 🌱 Tohum'dan 🌿 Dal'a yükseldi.

**Depo sağlığı:**
- Günlük keşif / türetme PR'larındaki kırmızı CI'lar önceki turda açıklanan zararsız durum (PR anında
  birleşip dal silindiği için 0 işli çalıştırma). Keşif, türetme ve zamanlayıcı çalıştırmaları başarılı;
  zamanlayıcı döngüsü işliyor. `ci.yml` önerisi hâlâ Kurucu onayı bekliyor.
- `scripts/gunluk.py`:
  - `order_absorption` artık `A - (A - B)` alt terimlerini `min A B` olarak okuyor; `π x = x - (x - π x)`
    gibi kesik-çıkarma kılıklı yutmalar Lean'e gönderilmiyor (2026-12-11-6'da 8 adayın 2'si).
  - Yeni `kapali_sabit` filtresi: `Nat.minFac 0` gibi değişkensiz birli alt terimler değeri aranan
    sabitlerden biriyse ya da sabit yerine konunca yasa doğrusal/halka sınıfına düşüyorsa aday elenir.
    `gcd (minFac 0) (x * y) = …` gibi gerçek içerik taşıyanlar (2 sabitiyle ebob) korunur.
  - Ek düzeltme (Sourcery bulgusu): `kapali_sabit` artık çalıştırmanın seçtiği sabitleri alıyor; yalnızca
    `[0]` ile aranan oturumda değeri 1 olan kapalı terimli adaylar gereksiz elenmiyor.

## 2026-12-12 (öğleden sonra)

**İncelenen:** sabah bakımından sonra eklenen 5 keşif oturumu (`2026-12-12` … `2026-12-12-5`), 32 aday;
ayrıca 4 türetme turu (`turetme-2026-12-12-0257` … `-1022`). Lean'in kanıtladığı aday yalnızca 3 idi ve
hiçbiri yeni bilgi taşımadığı için **terfi yapılmadı**:
- `2026-12-12` #1 (`gcd x (φ (φ x)) = gcd x (x - φ (φ x))`): `φ (φ x) ≤ x` ile LT-0168'in örneği.
- `2026-12-12` #3 (`φ (φ x) = φ (φ x) - (1 - x)`): `1 - x` yalnızca `x = 0`'da sıfırdan farklı; uç durum.
- `2026-12-12-4` #1 (`minFac (min x (max y (minFac x))) = minFac (max (minFac x) (min x y))`):
  `minFac x ≤ x` ile dağılma yasasının örneği (`2026-12-10-9` #1 ile aynı sınıf).

**Otomatik eklenen:** türetme motoru LT-0226'yı (LT-0067 + LT-0062 + LT-0166) ekledi. Türetme işi
kendi içinde `lake build` çalıştırıyor; ayrıca main üzerinde tam CI elle (workflow_dispatch) başlatıldı.

**Depo sağlığı:**
- Açık PR ve issue yok. Keşif / türetme PR'larındaki kırmızı CI'lar önceki turlarda açıklanan zararsız
  durum (0 işli çalıştırma). `ci.yml` önerisi hâlâ Kurucu onayı bekliyor.
- `scripts/gunluk.py`: `order_absorption` artık `A = A % B` biçimini de eliyor (`A < B ∨ B = 0`
  eşitsizliğinin kılığı; ör. `π x = π x % x`). Bu turdaki 32 adayın 12'si bu biçimdeydi; geçmiş
  534 adayda yalnızca biri Lean'le kanıtlanmıştı ve o da Mathlib'deki `Nat.mod_mod`'du.
  `A = A - B` biçimi (`A = 0 ∨ B = 0`) bilerek filtreye alınmadı, çünkü LT-0089 bu biçimde terfi edilmişti.

## 2026-12-14

**İncelenen:** 2026-12-12 öğleden sonra bakımından sonra eklenen 18 keşif oturumu (`2026-12-12-6` …
`2026-12-14-3`), 33 aday; ayrıca 10 türetme turu. 10 oturum hiç yeni aday üretmedi. Lean'in kanıtladığı
aday yalnızca 3 idi ve hiçbiri yeni bilgi taşımadığı için **terfi yapılmadı**:
- `2026-12-12-7` #1 (`max x 1 = gcd x (max x 1)`) ve `2026-12-13-2` #1 (`max x 1 = x + max x 1 % x`):
  `x ≥ 1` için `gcd x x = x` ve `x % x = 0`; `x = 0` yalnızca uç durum.
- `2026-12-14` #1 (`φ x * (y + y) = y * (φ x + φ x)`): `φ x` atomlu halka özdeşliği.

Otomatik kanıtlanamayan ama elle bakmaya değer adaylar (kanıt ileride):
`2026-12-14` #2 `φ (x + x * x) = φ x * φ (x + 1)` (ardışık sayılar aralarında asal) ve
`2026-12-12-8` #2 `gcd (x * y) (z * gcd x y) = gcd (x * z) (y * gcd x z)`.

**Otomatik eklenen:** türetme motoru LT-0227 … LT-0232'yi ekledi. Bunlardan LT-0227, LT-0230 ve LT-0232
(daha önce de LT-0203, LT-0205, LT-0207, LT-0219, LT-0222) aynı genel sonucun değişken yerine koyulmuş
örnekleri: `minFac (a * minFac b) = minFac (lcm a b)`. Neden: `sadelik.ozel_durum` iki yanı sayısal parmak
iziyle (bayt bayt) karşılaştırıyordu; `w * minFac m` gibi büyük ara değerlerde bir yan tablo sınırını
(`PHI_LIM`) aşıp geçersiz (-1) çıkınca eşitlik görülmüyor, özel durum kaçıyordu.

**Düzeltme ve türetim:**
- `scripts/sadelik.py`: `ozel_durum` artık yalnızca iki yanın da geçerli olduğu noktaları karşılaştırıyor
  (en az 200 nokta). Kütüphane taramasında yeni yakalananlar tam olarak bu 8 minFac lemması; başka değişiklik yok.
- LT-0233 `minFac (x * minFac y) = minFac (lcm x y)` (`elle-turetim`, LT-0185 ve LT-0194'ten): eksik
  genel sonuç. 8 örnek lemma Kural 10 gereği olduğu gibi kalıyor; `deprecated` etiketi Kurucu kararına bırakıldı.

**Depo sağlığı:** Açık issue yok. Keşif, türetme ve zamanlayıcı çalıştırmaları başarılı. main elle tam CI'dan
geçirildi. PR #69 (main'i günde bir derleme) Kurucu onayı bekliyor.

## 2026-12-15 · Ağaç yenilik testi

**Neden:** 14 Aralık turunda Lean'in kanıtladığı 3 keşif adayının üçü de yeni değildi; türetme turlarında
Lean'e gönderilen 120 adayın ~75'i ya `omega`/`ring` sınıfındaydı ya da kütüphanedeki bir lemmanın örneğiydi.
Var olan süzgeçler yalnızca birebir aynı metni ve sayısal "sadelik" ölçütlerini görüyordu.

**Değişiklik:** `scripts/agac_yenilik.py`. Bir aday şu durumlarda yeni sayılmaz ve Lean'e gönderilmez:
- **örnek:** kütüphanedeki ya da daha önce Lean'in kanıtladığı bir yasanın değişken yerine koyulmuş hâli
  (değişmelilik ve yön farkı dahil);
- **bir-adım:** bilinen bir yasa tek bir alt terimde uygulanınca iki yan birbirine dönüşüyor;
- **atomlu-sınıf:** φ x, gcd x y gibi alt terimler serbest değişken sayılınca halka ya da doğrusal (omega) özdeşliği;
- **sınır-koruması:** `max t 1` korumaları kaldırılınca eşitlik boşalıyor ya da yukarıdakilere düşüyor.

Test `gunluk.py`'de sadelik süzgecinden sonra, `turet.py`'de Lean'den önce (3 katı aday seçilip süzülür) ve
`promote` içinde uygulanır. `python scripts/agac_yenilik.py --gecmis` geçmiş adayları geriye dönük tarar.

**Ölçüm:** Son 4 türetme turunda (14-15 Aralık) Lean'e giden 120 adayın 72-78'i bu testle elenirdi
(çoğu atomsuz doğrusal özdeşlik, 10-11'i örnek, 3-4'ü bir adım). Yerel türetme denemesinde (`--adim 5
--boyut 11 --en-fazla 120`, Lean'siz) 298 adaya bakıldı, 178'i elendi, Lean'e 120 yeni aday kaldı. Keşif
tarafında 14 Aralık turunun 3 kanıtlı adayının üçünü de yakalıyor. Kütüphanedeki lemmalara dokunulmadı.


## 2026-12-15

**İncelenen:** 14 Aralık bakımından sonra eklenen 14 keşif oturumu (`2026-12-14-4` … `2026-12-15-8`), 17 aday;
ayrıca 9 türetme turu. 9 oturum hiç aday üretmedi. Lean'in kanıtladığı 5 aday yeni bilgi taşımadığı için
**terfi yapılmadı**:
- `2026-12-14-7` #1, #4, #6 (`lcm x (y + (x - 1)) = lcm x ((x + y) - 1)` vb.): `x ≥ 1`'de doğrusal, `x = 0`'da
  `lcm 0 y = 0`; yalnızca uç durum.
- `2026-12-15-8` #1, #2 (`φ x - y = φ x - min x y`): `φ x ≤ x` ile kesik çıkarmanın sınır yutması.

**Ağaç yenilik testi (PR #109) sonrası:** türetme turlarında Lean'e gönderilmeden elenen aday sayısı tur
başına 170-179 (çoğu atomlu-sınıf). Lean'e giden 120 adaydan "yalnızca kütüphaneyle kanıtlanan" pay
25-32'den 64-76'ya çıktı. Otomatik eklenen LT-0234 … LT-0239 testten ve `ozel_durum`'dan bağımsız olarak
yeniden tarandı; hiçbiri bilinen bir yasanın örneği değil. Keşif hattında testin elediği aday henüz yok
(`agacta_var: 0`), çünkü oturumların çoğu zaten aday üretmiyor.

**Günlük derleme:** `ci.yml`'deki `schedule` (04:30 UTC) 15 Aralık'ta hiç tetiklenmedi; bu depoda GitHub
zamanlayıcısı günde birkaç kez ve düzensiz çalışıyor (`zamanlayici.yml`'deki notla aynı durum). Düzeltme:
zamanlayıcı döngüsü her turda main'de son 20 saatte CI çalışıp çalışmadığına bakıyor, çalışmadıysa `ci.yml`'i
`workflow_dispatch` ile başlatıyor (döngü yeniden başlasa da günde bir kalır; başlatma hatası döngüyü durdurmaz).
`schedule` yedek olarak kaldı. main bu turda elle tam CI'dan geçirildi.

**SonarCloud:** kalite kapısı "E Security Rating on New Code" ile kırmızı; main'de 9 Aralık'tan beri hep
kırmızı, yani son bakımlarla gelmedi. SonarCloud raporu buradan okunamadı. İş akışlarında kullanıcı girdisini
doğrudan `run:` betiğine gömen yerler (`github.event.inputs.*`, `github.base_ref`) betik enjeksiyonu
bulgusunun bilinen kaynağı; hepsi `env:` üzerinden geçirildi. Girdiler artık doğrulanıyor: `ops` yalnızca
izinli işlem adlarını, `tarih` YYYY-AA-GG'yi, `terfi` 0-10 arası tam sayıyı kabul ediyor, aksi hâlde iş durur.
PR numarası ve dal adı da birleştirme betiğine `env:` üzerinden geçiyor (Sourcery'nin bulduğu, `ops` üzerinden
dal adına komut taşıma yolu kapandı). Kapının yeşile dönüp dönmediği birleştirmeden sonraki analizde görülecek.

### 2026-12-15 (gece): SonarCloud güvenlik bulguları

Kapının asıl nedeni SonarCloud API'sinden okundu: main'de 30 açık güvenlik bulgusu, hepsi 8-9 Aralık'tan.
"E" puanını iki BLOCKER veriyordu: `scripts/destek_paket.py`'de paketten gelen `key` ile `adaylar/` dışına
dosya yazılabilmesi (yol aşımı). Önceki PR'daki `env:` değişikliği bunlardan hiçbirine dokunmuyordu.

Düzeltmeler:
- `kesif.guvenli_yol` / `guvenli_ad`: yol depo (ya da verilen taban) dışına çıkarsa, ad `..` ya da seçenek
  gibi görünürse iş durur. `destek_paket.py`, `gunluk.py` (`--tarih`, `--oturum`, `--rapor`), `turet.py` ve
  `toplam.py` (`--cikti`), `kesif.py` (`--json`, `--lean`), `yenilik.py` (dosyalar, `--degisen` dal adı) bunu kullanıyor.
- İş akışlarındaki eylemler tam commit SHA'sına sabitlendi (etiket yorumda).
- `numpy` sürüm ve SHA-256 özetiyle sabitlendi (`requirements-ci.txt`, `--only-binary :all: --require-hashes`).
- `colab_destek.sh`: `curl` yalnızca HTTPS, `pip` sabitli gereksinim dosyasıyla.

### 2026-12-16: daha çok kanıt — varsayım denemesi, v4 taktikleri, tekrar eden hedefler

Ölçüm: açık varsayımlar (271) hiçbir otomatik çalışmada yeniden denenmiyordu (`varsayim_dene.py` yalnız elle,
Colab'da çalışıyordu). Türetme turlarında 39 turdaki 4645 Lean denemesinin 1789'u daha önceki bir turda zaten
"kolay" çıkmış bir hedefti; son iki turda 120 hedeften 22'si aynıydı (tekrar ölçümü Dot'un önerisi).

- `varsayim.yml`: açık varsayımları haftada iki kez (ve zamanlayıcıdan en geç 3 günde bir) v2 + v3 + v4
  taktikleriyle dener; aynı taktik sürümüyle denenmiş varsayım atlanır (`adaylar/varsayim_denemeleri.json`,
  `leanutil.TAKTIK_SURUMU`; Lean'in çöktüğü gruplar kaydedilmez). Kütüphanede zaten olan ifadeler atlanır.
  Kendi eşzamanlılık grubunda çalışır ve yalnızca `adaylar/` yazar; katalog main'de yenilenir. Rapor hangi
  taktiğin kaç kanıt verdiğini sayar; işe yarayan taktikler sonra günlük keşfe ve türetmeye alınır.
- `leanutil.v4_tactics`: çıkarma + çarpma için `Nat.mul_sub` dağıtımı + `ring_nf` (sıfır/pozitif ayrımlı ve
  ayrımsız), EBOB/mod + min/max için `gcd ≤`, `% <` ipuçlarıyla `grind` ve bölünebilirlikle iki yönlü kanıt.
- `turet.py`: önceki turlarda kütüphanesiz kanıtlanmış hedef ("kolay") yönden bağımsız eşlemeyle yeniden
  denenmez (`--tekrar-dene` ile kapatılır). Kuru çalıştırmada 120 hedefin 32'si boşaldı.

### 2026-12-16 (akşam): varsayım turu 300, EBOB paketi günlük keşifte

İlk varsayım turu (#138) 60 varsayımdan 30'unu 10 dakikada kanıtladı; 18'ini v4'ün EBOB/mod paketi verdi.
- `varsayim.yml`: bir turdaki en fazla varsayım 60 → 300 (kalan 216 varsayım tek turda denenir).
- `gunluk.py`: Lean kanıt denemesine v2 + v3 taktiklerinin yanında v4 `ebob` paketi eklendi.

## 2026-12-17

**İncelenen:** 15 Aralık bakımından sonra eklenen 20 keşif oturumu (`2026-12-15-9` … `2026-12-17-9`), 78 aday;
ayrıca 2 varsayım turu (`varsayim-2026-12-16-1826`, `varsayim-2026-12-17-0458`; 70 kanıtlanan varsayım) ve
14 türetme turu. Lean'in kanıtladığı 22 keşif adayından yalnızca ikisi yeni bilgi taşıyor. Alınmayanlar:
- `Nat.minFac` yutmaları (`2026-12-15-9`, `2026-12-16-4`, `2026-12-17-7`): `minFac x ≤ x` / `minFac` asal
  olduğu için sabit; `max`'lı biçimler yalnızca bir eşitsizliğin kılığı.
- `lcm`/`gcd` yutmaları (`2026-12-16-9` #2, #3, #4, #6: `x * y = lcm (min x y) (x * y)` vb.): bölünebilirlikten
  ibaret; #5 Mathlib'de var (`Nat.gcd_mul_lcm`).
- `2026-12-16-3` (`· * min x 1`), `2026-12-15-9` #4 (`minFac 0 = 2` sabiti): uç durum.
- `2026-12-17-3` #1: `tsub_tsub_tsub_cancel_left`'in `y % x ≤ x` ile örneği.
- Varsayım turlarındaki 70 kanıt: neredeyse tamamı `gcd ≤ x` / `gcd ∣ x` yutması ya da `x = 0`/`1 - x` uç
  durumu; `x * (y - z) = x * y - x * z` ve `x * x - y * y = (x + y) * (x - y)` Mathlib'de var (`Nat.mul_sub`,
  `Nat.sq_sub_sq'`). Terfi yapılmadı.

**Terfi (2):**
- LT-0250 `x % max x y = min x y % y`
- LT-0251 `x % min x y = max x y % y`

**Türetim (2, `elle-turetim`, `rw` ile):**
- LT-0252 `Nat.gcd x (x % y) = Nat.gcd x (x % min x y)`: LT-0178 + LT-0251.
- LT-0253 `min x y % y = x % Nat.gcd y (max x y)`: LT-0250 + LT-0179.

**Depo sağlığı:**
- `Günlük keşif` 17 Aralık 00:14 çalıştırması kırmızı: `gh pr merge` GitHub'dan 502 aldı ama birleştirme
  arka planda gerçekleşti (PR #146 birleşmiş); betik çakışma sanıp yeniden denedi ve "Merge already in
  progress" ile düştü. `scripts/pr_birlestir.sh` artık başarısız birleştirmeden sonra PR'ın zaten birleşip
  birleşmediğine REST ile bakıyor; birleşmişse başarıyla çıkıyor.
- Türetme PR'larındaki kırmızı CI'lar bilinen durum (PR açılır açılmaz otomasyon birleştiriyor, 0 iş).
- `lt.py terfi`: ağaç yenilik uyarısı adayı kendi kaydıyla eşleştiriyordu (her terfide "örnek: <kendisi>").
  Aday artık bilinen yasa listesinden çıkarılıp sınanıyor.

**Durum:** 243 lemma, en derin nesil 6.

## 2026-12-21

**İncelenen:** 17 Aralık bakımından sonra eklenen 52 keşif oturumu (`2026-12-17-10` … `2026-12-21-8`),
108 aday; ayrıca 1 varsayım turu (`varsayim-2026-12-19-1507`: 89 denendi, 0 kanıtlandı) ve türetme turları.
Lean'in kanıtladığı 38 adayın hiçbiri terfi ölçütünü geçmedi:
- 28'i φ/minFac'ın yalnızca temel sınırlarının kılığı (`x - y = max x (Nat.totient y) - y`,
  `x + (y - Nat.totient y) = (x + y) - Nat.totient y`, `Nat.minFac x = 1 + (Nat.minFac x - 1)`, … ;
  `add_tsub_assoc_of_le` + `Nat.totient_le` / `Nat.minFac_pos` örnekleri).
- `Nat.gcd x (x % y) = Nat.gcd x (x - x % y)`: `Nat.gcd_self_sub_right` örneği;
  `x % max x y = (x - (x - y)) % y`: LT-0250'nin `x - (x - y) = min x y` ile yazılmışı.
- `x - y = Nat.lcm (x - y) (min x 1)`, `x + x = (x + x) * min x 1`: 0/1 uç durumu.
- Kalan birkaç minFac/mod adayı (ör. `Nat.minFac x - Nat.minFac (x + 1) = Nat.minFac x - Nat.minFac (1 - x)`,
  ardışık iki sayıdan birinin çift olmasının kılığı) dağınık biçimde; terfi yapılmadı.

**Türetim (2, `elle-turetim`, `rw` ile):**
- LT-0261 `Nat.gcd x (min x y) * Nat.gcd x (max x y) = x * Nat.gcd x y`: LT-0224 + LT-0168 + LT-0195.
- LT-0262 `Nat.gcd x (min x y) * Nat.gcd y (min x y) = Nat.gcd x y * min x y`: LT-0225 + LT-0168 (iki yönde).

**Depo sağlığı:**
- `Günlük keşif` 21 Aralık 14:16 çalıştırması kırmızı: PR #249 açıldı, ama `create-pull-request` etiketi
  eklerken GitHub yeni PR'ın düğümünü bulamadı ("Could not resolve to a node"), adım düştü ve birleştirme
  atlandı (PR bir sonraki turda birleşti). `gunluk.yml`, `turetme.yml`, `varsayim.yml`: etiket artık PR
  açılışında değil, birleştirme adımında REST ile ve ölümcül olmadan ekleniyor.
- Türetme PR'larındaki kırmızı CI'lar bilinen durum (PR açılır açılmaz birleşiyor, 0 iş); main'in
  zamanlanmış CI'ı yeşil.
- `scripts/gunluk.py`: `birli_sinir` filtresi. φ/minFac/π içeren bir yasa, bu işlemler yerine yalnızca
  temel sınırlarını sağlayan rastgele fonksiyonlar (φ t ≤ t, 2 ≤ minFac t ≤ t, …) konduğunda da tutuyorsa
  Lean'e gönderilmiyor. Bu dönemin 38 kanıtlı adayından 28'ini eler; bölünebilirlik/asallık kullanan
  yasalara dokunmaz. (Kütüphanedeki 7 eski φ lemması da bu sınıfta, ör. LT-0146, LT-0147; silinmedi.)

**Durum:** 252 lemma, en derin nesil 7.

## 2026-12-22: sınır kılığı φ lemmaları

`birli_sinir` filtresi kütüphanedeki tüm φ/minFac/π lemmalarına uygulandı; 7 lemma takıldı. Altısı, başka
hiçbir lemmanın kullanmadığı, yalnızca φ'nin temel sınırlarını söyleyen eşitlikler olduğu için kaldırıldı
(ID'leri `.son_id` ile rezerve kalır):
- LT-0145 `φ(φ x) = min (φ(φ x)) (x + y)`: `φ n ≤ n` (iki kez) + `x ≤ x + y`.
- LT-0146 `max (φ x) (x - 1) = max (φ(φ x)) (x - 1)`: `φ n < n` (n ≥ 2), `φ 1 = 1`.
- LT-0147 `φ x - y = φ(max x y) - y`: `φ n ≤ n`.
- LT-0148 `φ(max x (1 - y)) = max (φ x) (1 - y)`: `φ 1 = 1`, `0 < φ n` (n ≥ 1).
- LT-0174 `φ(x % y) = φ(x % y) % y`: `φ n ≤ n` + `x % y < y`.
- LT-0193 `gcd x (φ x) = gcd x (x - φ x)`: `Nat.gcd_self_sub_right` + `Nat.totient_le`.

Kalan: LT-0151 `φ(min x (x * y)) = φ x * min y 1` da yalnızca `φ 0 = 0` uç durumu, ama LT-0159 onu
kullandığı için yerinde bırakıldı.

## 2026-12-24

**İncelenen:** 21 Aralık bakımından sonra eklenen 37 keşif oturumu (`2026-12-21-9` … `2026-12-24-9`), 52 aday;
ayrıca 2 varsayım turu (`varsayim-2026-12-22-1654`: 34 denendi, 0 kanıt; `varsayim-2026-12-23-1648`: 19 denendi,
1 kanıt, o da Mathlib'de var: `Nat.mul_sub_one`) ve türetme turları. Lean'in kanıtladığı 6 adayın hiçbiri terfi
ölçütünü geçmedi, **terfi yapılmadı**:
- `2026-12-22-11` #7 (`x * (y - x) = (x % y) * (y - x)`) ve `2026-12-24-7` #1 (`x * (y - x) = min x y * (y - x)`):
  ortak çarpan `y - x`; yalnızca `x < y → x % y = x` (ya da `min x y = x`) diyor.
- `2026-12-22-11` #10, #11 (`x * y = (x * y) - (1 - x)`, `x % y = (x % y) - (1 - x)`): `x = 0` uç durumu.
- `2026-12-22-11` #9 (`x * (y - 1) = (x * y) - x`): Mathlib'de var (`Nat.mul_sub_one`).
- `2026-12-22-12` #4 (`x + (x - y % x) = (x + x) - y % x`): `add_tsub_assoc_of_le` + `y % x ≤ x` örneği.

**Türetim (2, `elle-turetim`, `rw` ile):**
- LT-0264 `x % max x y + x % min x y = x % y`: LT-0250 + LT-0251 (`min_add_max`'ın mod karşılığı).
- LT-0265 `Nat.gcd x (min x y) * Nat.gcd y (min x y) * Nat.lcm x y = x * y * min x y`: LT-0262 + `Nat.gcd_mul_lcm`.

**Depo sağlığı:**
- Son 21 Aralık'tan beri başarısız çalıştırma yok (tek kırmızı, 22 Aralık 08:22'deki türetme PR'ının bilinen
  0 işli CI'ı). Keşif, türetme, varsayım ve günlük CI çalıştırmaları yeşil. Zamanlayıcıdaki "cancelled"
  çalıştırmalar tasarım gereği (yeni döngü eskisini iptal ediyor).
- `scripts/gunluk.py`: `kosul_kiligi` filtresi. İki biçim Lean'e gönderilmiyor: (1) iki yan da çarpım ve
  (çarpanlar düzleştirilince) ortak çarpan sıfır olabilen bir kesik çıkarma (`A * (b - a) = A' * (b - a)`: yalnızca
  `a < b → A = A'`; hiç sıfır olmayan `(x + 1) - x` gibi çarpanlar koşulsuz olduğu için filtreye girmez); (2) `A = A - B`
  ve `B` biçimi gereği yalnızca 0/1 (`1 - t`, `min t 1`: uç durum). LT-0089 `x - y = (x - y) - (y - x)` gibi `B`'si başka değerler
  alan yasalar filtreye girmez. Geçmiş 822 adayda 7'sini eliyor; hepsi önceki turlarda uç durum/eşitsizlik kılığı
  diye terfi edilmemiş adaylar, biri de kütüphanedeki LT-0100 `x * (x - y) = (x - y) * max x y` (aynı sınıf;
  dokunulmadı).

**Durum:** 249 lemma, en derin nesil 7. Katalog dosyaları (`docs/KATALOG.md`, `docs/AGAC.md`, README sayısı) bu PR'a
konmadı; birleşince `katalog.yml` üretiyor.

## 2026-12-25: LT-0100

LT-0100 `x * (x - y) = (x - y) * max x y` kaldırıldı (ID'si rezerve kalır). `kosul_kiligi` filtresinin birinci biçimi:
ortak çarpan `x - y` sıfır olabildiği için yasa yalnızca `y < x → max x y = x` diyor. Başka hiçbir lemma kullanmıyordu.
Filtre kütüphanenin geri kalanına uygulandı; başka lemma takılmadı.

## 2026-12-31

**İncelenen:** 24 Aralık bakımından sonra eklenen 85 keşif oturumu (`2026-12-24-10` … `2026-12-31-8`), 58 aday;
ayrıca 3 varsayım turu (`varsayim-2026-12-26-1549`, `-12-29-1756`, `-12-30-1714`: 62 denendi, 0 kanıt) ve türetme
turları (kütüphaneye ekleme yok). 49 aday (çoğu `minFac`/`%` içeren) otomatik kanıtlanamadı. Lean'in kanıtladığı 9 adayın
hiçbiri terfi ölçütünü geçmedi, **terfi yapılmadı**:
- `2026-12-25-7` #1 (`x - y = (x - y) * min x 1`), `2026-12-31` #1 (`x % y = (x % y) * min x 1`), `2026-12-28-7` #1
  (`x + x = lcm (x + x) (min x 1)`): `x = 0` uç durumu.
- `2026-12-25-9` #2 (`minFac x = minFac (x * (x % minFac 0))`): `minFac 0 = 2`; yalnızca "çift sayının en küçük asal
  böleni 2" diyor.
- `2026-12-26-4` #2 (`x % min x y = x % gcd y (min x y)`), `2026-12-28` #1 (`lcm x (max x y) = max x (lcm y (min x y))`),
  `2026-12-28` #2 (`lcm x y = lcm (max x y) (min x y)`), `2026-12-28-8` #12 (`min x (y - x) = min (x % y) (y - x)`):
  `x ≤ y` / `y ≤ x` durum ayrımıyla `lcm_self`, `mod_self`, `x < y → x % y = x` örneklerine iniyor.
- `2026-12-26-9` #16 (`lcm x y = lcm x (lcm y (x - (x - y)))`): `x - (x - y) = min x y` ile lcm yutması.

**Türetim (2, `elle-turetim`, `rw` ile):**
- LT-0266 `Nat.gcd x (x - y) * Nat.lcm x (min x y) = x * min x y`: LT-0168 + `Nat.gcd_mul_lcm`.
- LT-0267 `Nat.gcd x (y - x) * Nat.lcm x (max x y) = x * max x y`: LT-0195 + `Nat.gcd_mul_lcm`.
LT-0195 🌱 Tohum'dan 🌿 Dal'a yükseldi.

**Depo sağlığı:**
- 25 Aralık'tan beri tek başarısız çalıştırma: 27 Aralık 13:00 "Günlük keşif" (workflow_dispatch). `lean-action` elan'ı
  indirirken `curl: (22) ... 503` aldı (geçici sunucu hatası); sonraki çalıştırmalar yeşil, düzeltme gerekmedi. Zamanlayıcıdaki
  "cancelled" çalıştırmalar tasarım gereği.
- `scripts/gunluk.py`: `kosul_kiligi` filtresine üçüncü biçim. `A = A * B`, `A = B * A` ve `A = lcm A B` (iki sırayla),
  `B` yalnızca 0/1 (`min t 1`, `1 - t`) ise Lean'e gönderilmiyor: `B = 1`'de iki yan özdeş, `B = 0`'da yasa yalnızca `A = 0`
  der. Geçmiş adaylarda 7'sini daha eliyor (bu turdaki 3'ü dahil; hepsi uç durum diye terfi edilmemişti); kütüphanede
  takılan lemma yok.

**Durum:** 250 lemma, en derin nesil 7. Katalog dosyaları (`docs/KATALOG.md`, `docs/AGAC.md`, README sayısı) bu PR'a konmadı;
birleşince `katalog.yml` üretiyor.

## 2026-12-28 turu (PR #405; 31 Aralık turuyla birleştirildi)

28 Aralık'ta hazırlanan tur onay beklerken 31 Aralık turu aynı adayları inceledi ve `kosul_kiligi` filtresine aynı eki
yaptı. Burada yalnızca o turda olmayanlar kaldı. İlk hâlindeki iki terfi (`2026-12-28` #2, `2026-12-26-4` #2) 31 Aralık
kararına uyularak çıkarıldı.

**Otomatik kanıtlanamayan iki adayın kanıtı ve türetim (3):**
- LT-0268 `x % min x y = (x - y) % y` (`2026-12-28-8` #16): `Nat.mod_eq_sub_mod`'un koşulsuz biçimi; LT-0251'den.
- LT-0269 `Nat.gcd x (min x y) = Nat.gcd (min x y) (x % y)` (`2026-12-26-4` #1): Öklid adımının min'li biçimi.
- LT-0270 `Nat.gcd (min x y) (x % y) * Nat.gcd (min x y) (y % x) = Nat.gcd x y * min x y`: LT-0269 (iki yönde) + LT-0262.

**Türetme motoru tükenmiş:** 22 Aralık'tan beri hiçbir tur lemma eklemedi. Havuzdaki zincir adaylarının tamamı otomatik
eklemenin Lean gerektirmeyen ölçütlerinden geçirildi: bu üç lemmayla birlikte 14.132 adaydan eklenebilecek olan 0
(8.982'si yalnızca basit bir ifadenin kılığı). Turlar buna rağmen her seferinde 120 hedefi Lean'de deniyordu.
- `scripts/turet.py`: bu ölçütler `terfi_engeli`'nde toplandı ve `--terfi` açıkken Lean'den önce uygulanıyor.
  Eklenebilecek aday yoksa Lean çalışmıyor, kayıt yazılmıyor. Kütüphaneye neyin girebileceği değişmedi.
- `turetme.yml`: kayıt yoksa derleme ve PR adımları atlanıyor. Kütüphaneye yeni türden lemma girdikçe motor
  kendiliğinden yeniden aday bulur.

**PR #161** (17 Aralık, takılı kalmış türetme) hâlâ açık. LT-0250 kimliği artık başka bir lemmanın, ifadesi de LT-0259 ile
aynı; birleştirilecek bir şey kalmadı. Kapatma kararı Kurucu'ya bırakıldı.

**Durum:** 253 lemma, en derin nesil 7.

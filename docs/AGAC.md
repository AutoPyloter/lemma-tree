# Lemma Ağacı

> Otomatik üretilir. Ok yönü: **kullanılan → kullanan**. Kökler (nesil 0) solda.

🌳 **Etkileşimli görsel ağaç:** [tarayıcıda aç](https://htmlpreview.github.io/?https://github.com/AutoPyloter/lemma-tree/blob/main/docs/agac.html) · GitHub Pages açıksa: https://autopyloter.github.io/lemma-tree/agac.html

**250** lemma (**181** içerik taşıyan, 69 sadeleşen) · **1** katkıcı · en derin nesil: **7** · 🍎 Meyve: **0** · 🌳 Gövde: **9** · 🌿 Dal: **81** · 🌱 Tohum: **160**

```mermaid
graph LR
  LT0001["🌿 LT-0001<br/>Ardışık kesik farkların toplamı"]:::dal
  LT0002["🌱 LT-0002<br/>Kesik fark artı maksimum"]:::tohum
  LT0003["🌱 LT-0003<br/>Kesik fark artı minimum"]:::tohum
  LT0004["🌱 LT-0004<br/>y ile z'nin yer değiştirmesi altında değişmezlik"]:::tohum
  LT0005["🌱 LT-0005<br/>Kesik farkın minimumu"]:::tohum
  LT0006["🌱 LT-0006<br/>Minimumu kaydırma"]:::tohum
  LT0007["🌿 LT-0007<br/>Maksimumu kaydırma"]:::dal
  LT0008["🌱 LT-0008<br/>Toplamın maksimumunu dışarı alma"]:::tohum
  LT0009["🌱 LT-0009<br/>Kesik farkı toplamın içine alma"]:::tohum
  LT0010["🌱 LT-0010<br/>İç içe kesik fark"]:::tohum
  LT0011["🌿 LT-0011<br/>Maksimumdan çıkarma"]:::dal
  LT0012["🌱 LT-0012<br/>Minimumu kesik farkla yazma"]:::tohum
  LT0013["🌿 LT-0013<br/>Kıstırma (clamp) — toplam biçimi"]:::dal
  LT0014["🌿 LT-0014<br/>Kıstırma (clamp) — sıra değişimi"]:::dal
  LT0015["🌿 LT-0015<br/>Alttan kıstırma"]:::dal
  LT0016["🌱 LT-0016<br/>x ile y arasında gizli simetri"]:::tohum
  LT0017["🌱 LT-0017<br/>İki katın kesik farkı"]:::tohum
  LT0018["🌿 LT-0018<br/>Mutlak fark: toplam = maksimum"]:::dal
  LT0019["🌿 LT-0019<br/>Maksimum = toplam eksi minimum"]:::dal
  LT0020["🌱 LT-0020<br/>İki yönlü kesik farktan biri sıfırdır"]:::tohum
  LT0021["🌳 LT-0021<br/>Mutlak fark = maksimum eksi minimum"]:::govde
  LT0022["🌿 LT-0022<br/>İki yönlü farkların maksimumu"]:::dal
  LT0023["🌱 LT-0023<br/>Çapraz simetri: x·min(y, yz) = y·min(x, xz)"]:::tohum
  LT0024["🌿 LT-0024<br/>x ile kırpılınca min(y,z) yerine y·z"]:::dal
  LT0025["🌱 LT-0025<br/>Çift kırpmada çarpanı değiştirme"]:::tohum
  LT0026["🌱 LT-0026<br/>Ortak eksilenli farkların minimumu"]:::tohum
  LT0027["🌿 LT-0027<br/>Çarpımla kırpılan farkı dışarı alma"]:::dal
  LT0028["🌿 LT-0028<br/>Mutlak fark için üçgen eşitsizliği"]:::dal
  LT0029["🌿 LT-0029<br/>Mutlak fark sıfırsa sayılar eşittir"]:::dal
  LT0030["🌿 LT-0030<br/>Mutlak fark ötelemeyle değişmez"]:::dal
  LT0031["🌿 LT-0031<br/>Mutlak fark büyük sayıyı aşamaz"]:::dal
  LT0032["🌿 LT-0032<br/>İki yönlü farkların maksimumu artı minimum = maksimum"]:::dal
  LT0033["🌱 LT-0033<br/>Dört nokta için üçgen eşitsizliği"]:::tohum
  LT0034["🌱 LT-0034<br/>Toplamla çarpımın maksimumu"]:::tohum
  LT0035["🌱 LT-0035<br/>Maksimumla çarpımın maksimumu"]:::tohum
  LT0036["🌿 LT-0036<br/>Toplananı maksimumdan dışarı alma (çarpımlı)"]:::dal
  LT0037["🌱 LT-0037<br/>İki ile kırpılmış çarpım"]:::tohum
  LT0038["🌱 LT-0038<br/>Çarpanın sıfır-bir anahtarı"]:::tohum
  LT0039["🌱 LT-0039<br/>Toplam, x sıfır değilse korunur"]:::tohum
  LT0040["🌿 LT-0040<br/>Karelerin minimumu = minimumun karesi"]:::dal
  LT0041["🌱 LT-0041<br/>x ile kırpılınca çarpan büyütülebilir"]:::tohum
  LT0042["🌱 LT-0042<br/>Çapraz simetri (max): x·max(y, yz) = y·max(x, xz)"]:::tohum
  LT0043["🌿 LT-0043<br/>x ile z arasında gizli simetri (max)"]:::dal
  LT0044["🌿 LT-0044<br/>Maksimumdan çıkarmayı ardışık farka açma"]:::dal
  LT0045["🌱 LT-0045<br/>Karelerin maksimumu = maksimumun karesi"]:::tohum
  LT0046["🌱 LT-0046<br/>Kırpmada toplam yerine maksimum"]:::tohum
  LT0047["🌱 LT-0047<br/>Kırpılmış toplam = kırpılmış maksimum"]:::tohum
  LT0048["🌱 LT-0048<br/>Kare ile kıstırma"]:::tohum
  LT0049["🌿 LT-0049<br/>Kırpmada çarpanı maksimumla büyütme"]:::dal
  LT0050["🌿 LT-0050<br/>Alttan kıstırmada sıra değişimi"]:::dal
  LT0051["🌿 LT-0051<br/>Üç katlı kesik fark"]:::dal
  LT0052["🌱 LT-0052<br/>Kırpılmış kesik farkın çözülmesi"]:::tohum
  LT0053["🌿 LT-0053<br/>x ile y arasında gizli simetri (toplamlı)"]:::dal
  LT0054["🌱 LT-0054<br/>Maksimumu aşan kısmı ekleme"]:::tohum
  LT0055["🌱 LT-0055<br/>Maksimuma fazlalığı ekleme"]:::tohum
  LT0056["🌿 LT-0056<br/>Minimumdan çıkarmada çıkanı kırpma"]:::dal
  LT0057["🌱 LT-0057<br/>Minimum, maksimumun fazlasıyla yazılır"]:::tohum
  LT0058["🌱 LT-0058<br/>Ardışık farkın iki maksimumla yazılışı"]:::tohum
  LT0059["🌱 LT-0059<br/>Kıstırmanın iki biçiminin birleşimi"]:::tohum
  LT0060["🌱 LT-0060<br/>Alttan kıstırmanın iki biçiminin birleşimi"]:::tohum
  LT0061["🌱 LT-0061<br/>EBOB'da çift kayma: gcd(2x, x+y) = gcd(x+y, 2y)"]:::tohum
  LT0062["🌳 LT-0062<br/>Toplamla EBOB'da çarpanı kaydırma"]:::govde
  LT0063["🌿 LT-0063<br/>Mutlak fark = iki yönlü kesik farkların EBOB'u"]:::dal
  LT0064["🌿 LT-0064<br/>EBOB sıralamaya bakmaz: gcd(x,y) = gcd(max, min)"]:::dal
  LT0065["🌿 LT-0065<br/>Minimum çarpımı böler: min = gcd(x·y, min)"]:::dal
  LT0066["🌱 LT-0066<br/>Ardışık sayıların aralarında asallığıyla çarpanı atma"]:::tohum
  LT0067["🌳 LT-0067<br/>EBOB'da çarpanın içine öteleme"]:::govde
  LT0068["🌳 LT-0068<br/>İç EBOB'u çarpana gömme"]:::govde
  LT0069["🌱 LT-0069<br/>Karelerin EBOB'u = EBOB'un karesi"]:::tohum
  LT0070["🌿 LT-0070<br/>Toplamla EBOB'da kareleri değiştirme"]:::dal
  LT0071["🌱 LT-0071<br/>Mutlak farkı sıfır olan sayılar her noktaya eşit uzaklıktadır"]:::tohum
  LT0072["🌿 LT-0072<br/>EBOB biçimli mutlak fark ötelemeyle değişmez"]:::dal
  LT0073["🌱 LT-0073<br/>Ötelenmiş EBOB biçimli mutlak fark büyük sayıyı aşamaz"]:::tohum
  LT0074["🌿 LT-0074<br/>x ile y arasında gizli simetri (min'li)"]:::dal
  LT0075["🌱 LT-0075<br/>Kırpılmış toplamı farkla yazma"]:::tohum
  LT0076["🌱 LT-0076<br/>Çarpım ve EBOB ile maksimum"]:::tohum
  LT0077["🌿 LT-0077<br/>Çarpımın maksimumu: max(x, xy) = x·max(y,1)"]:::dal
  LT0078["🌱 LT-0078<br/>Kare ile bir'in maksimumu"]:::tohum
  LT0079["🌱 LT-0079<br/>EBOB içine maksimumu gömme"]:::tohum
  LT0080["🌿 LT-0080<br/>Maksimum çarpımı böler: max = gcd(max, x·y)"]:::dal
  LT0081["🌱 LT-0081<br/>İki EBOB'un çarpımı = x·y"]:::tohum
  LT0082["🌿 LT-0082<br/>Maksimumdaki fazlalığı minimumla yazma"]:::dal
  LT0083["🌱 LT-0083<br/>Toplam ile iç farkın maksimum biçimi"]:::tohum
  LT0084["🌱 LT-0084<br/>Toplam pozitif ⇔ en büyük pozitif"]:::tohum
  LT0085["🌱 LT-0085<br/>Kesik farkla çarpımı kırpma"]:::tohum
  LT0086["🌱 LT-0086<br/>İki gizli simetrinin buluşması"]:::tohum
  LT0087["🌱 LT-0087<br/>Maksimumdaki fazlalık, rolleri değiştirerek"]:::tohum
  LT0088["🌱 LT-0088<br/>Toplamlı çarpımın maksimumu, kapalı biçim"]:::tohum
  LT0089["🌱 LT-0089<br/>Ters yöndeki fark hep sıfırdır"]:::tohum
  LT0090["🌱 LT-0090<br/>Bir ile kırpılmış maksimum"]:::tohum
  LT0091["🌱 LT-0091<br/>Bir'den büyük kısmı ayırma"]:::tohum
  LT0092["🌿 LT-0092<br/>EBOB = gcd(toplam, minimum)"]:::dal
  LT0093["🌱 LT-0093<br/>Toplam pozitif ⇔ EBOB pozitif"]:::tohum
  LT0094["🌱 LT-0094<br/>EBOB'un pozitifliğinde min yerine çarpım"]:::tohum
  LT0095["🌱 LT-0095<br/>Bir ile kırpılmış EBOB'da öteleme"]:::tohum
  LT0096["🌿 LT-0096<br/>İki yönlü farkların maksimumu = EBOB'u"]:::dal
  LT0108["🌿 LT-0108<br/>EBOB'de kare yerine çarpım"]:::dal
  LT0109["🌱 LT-0109<br/>Fark ile çarpımın minimumu"]:::tohum
  LT0110["🌱 LT-0110<br/>Max eksi min, iki kesik farkın EBOB'u"]:::tohum
  LT0111["🌿 LT-0111<br/>Üç lemmalık zincirle EBOB"]:::dal
  LT0112["🌿 LT-0112<br/>LT-0111'in genellemesi: çarpan serbest"]:::dal
  LT0113["🌿 LT-0113<br/>Toplamla EBOB'da çapraz simetri"]:::dal
  LT0114["🌿 LT-0114<br/>Toplam eksi min, bir EBOB olarak"]:::dal
  LT0115["🌿 LT-0115<br/>Toplamla EBOB'da iç toplamı değiştirme"]:::dal
  LT0116["🌱 LT-0116<br/>Min içinde çarpımı min ile değiştirme"]:::tohum
  LT0117["🌱 LT-0117<br/>Toplamla EBOB'da çarpanı değiştirme"]:::tohum
  LT0118["🌿 LT-0118<br/>EBOB'da 3x + y kaydırması"]:::dal
  LT0119["🌿 LT-0119<br/>Max ve min'in EBOB'u, çarpım kaydırmasıyla"]:::dal
  LT0120["🌱 LT-0120<br/>Toplam ve min'in EBOB'u, çarpım kaydırmasıyla"]:::tohum
  LT0121["🌱 LT-0121<br/>Mutlak fark artı min, bir EBOB olarak"]:::tohum
  LT0122["🌿 LT-0122<br/>Toplamla EBOB'da xy yerine x(x + 2y)"]:::dal
  LT0123["🌱 LT-0123<br/>Toplamla EBOB'da xy yerine y(2x + y)"]:::tohum
  LT0124["🌱 LT-0124<br/>3x + y kaydırması ile max-min EBOB'u"]:::tohum
  LT0125["🌱 LT-0125<br/>İç EBOB ile max-min EBOB'u"]:::tohum
  LT0126["🌿 LT-0126<br/>Min, EKOK'un böleni"]:::dal
  LT0127["🌿 LT-0127<br/>EBOB, min'in böleni"]:::dal
  LT0128["🌱 LT-0128<br/>φ(x), φ(xy)'yi böler"]:::tohum
  LT0129["🌿 LT-0129<br/>φ(x·ebob(x,y)) = φ(x)·ebob(x,y)"]:::dal
  LT0130["🌱 LT-0130<br/>Mod'da y kaydırması (y = 0 dahil)"]:::tohum
  LT0131["🌱 LT-0131<br/>Kalanın kalanı, ilk bölene göre değişmez"]:::tohum
  LT0132["🌱 LT-0132<br/>Kalan ile max'ın toplamı"]:::tohum
  LT0133["🌱 LT-0133<br/>Kendinden büyük bölenle kalan"]:::tohum
  LT0134["🌱 LT-0134<br/>0 ya da 1'e göre kalanda çarpım"]:::tohum
  LT0135["🌱 LT-0135<br/>x'in kendi katına göre kalanı"]:::tohum
  LT0136["🌿 LT-0136<br/>Kalan böleninden küçüktür (karelerle)"]:::dal
  LT0137["🌿 LT-0137<br/>Kalanın min'i, 0/1 çarpanıyla"]:::dal
  LT0138["🌱 LT-0138<br/>Min ile EBOB/EKOK yer değiştirmesi"]:::tohum
  LT0139["🌱 LT-0139<br/>Çarpım ile EKOK, min'e karşı aynı EBOB'u verir"]:::tohum
  LT0140["🌿 LT-0140<br/>3 ve üstünde φ en az 2"]:::dal
  LT0141["🌱 LT-0141<br/>φ(x), φ(ekok x y)'yi böler"]:::tohum
  LT0142["🌱 LT-0142<br/>φ(x+1) ≤ x, min ile"]:::tohum
  LT0143["🌱 LT-0143<br/>φ(min x 3) = min 2 φ(x)"]:::tohum
  LT0144["🌱 LT-0144<br/>φ(1 + min x 2) = min 2 φ(x+1)"]:::tohum
  LT0149["🌿 LT-0149<br/>φ(2x) = φ(x · ebob(x, 2))"]:::dal
  LT0150["🌿 LT-0150<br/>φ(min x xy) = min φ(x) φ(xy)"]:::dal
  LT0151["🌿 LT-0151<br/>φ(min x xy) = φ(x)·min y 1"]:::dal
  LT0152["🌱 LT-0152<br/>φ(2x) = φ(x) · ebob(x, 2)"]:::tohum
  LT0153["🌱 LT-0153<br/>Kesik farkın kalanı, bölenden çıkarılınca"]:::tohum
  LT0154["🌱 LT-0154<br/>Kalandan böleni çıkarmak"]:::tohum
  LT0155["🌱 LT-0155<br/>x ve y, farklarına göre aynı kalanı verir"]:::tohum
  LT0156["🌱 LT-0156<br/>Kalan, bölüm en az 1 iken farkı aşmaz"]:::tohum
  LT0157["🌱 LT-0157<br/>Çapraz kalanlar: (x mod y) mod (y mod x)"]:::tohum
  LT0158["🌱 LT-0158<br/>x mod (x mod y), hem x'ten hem y'den küçük"]:::tohum
  LT0159["🌱 LT-0159<br/>min(φx, φ(xy)) = φ(x)·min y 1"]:::tohum
  LT0160["🌱 LT-0160<br/>min(x², y mod x) = min(x,1)·(y mod x)"]:::tohum
  LT0161["🌱 LT-0161<br/>EBOB'da min yerine EKOK"]:::tohum
  LT0162["🌱 LT-0162<br/>EKOK'ta min yerine EBOB"]:::tohum
  LT0163["🌱 LT-0163<br/>min(x, ekok) = ekok(x, min(y, ebob))"]:::tohum
  LT0164["🌿 LT-0164<br/>Türetilmiş: LT-0067 + LT-0062 + LT-0068 + LT-0113"]:::dal
  LT0165["🌿 LT-0165<br/>Türetilmiş: LT-0062 + LT-0070 + LT-0068"]:::dal
  LT0166["🌳 LT-0166<br/>ebob(x, yz) = ebob(x, y·(z mod x))"]:::govde
  LT0167["🌱 LT-0167<br/>ebob(x, y) = ebob(x, y mod xz)"]:::tohum
  LT0168["🌳 LT-0168<br/>ebob(x, x − y) = ebob(x, min x y)"]:::govde
  LT0169["🌱 LT-0169<br/>ebob(x², 4) yalnızca x'in paritesine bağlı"]:::tohum
  LT0170["🌱 LT-0170<br/>ebob(x, 2) = ebob(2, x·ebob(x, y))"]:::tohum
  LT0171["🌱 LT-0171<br/>xy'nin paritesi, y yerine ebob(y, 2) ile"]:::tohum
  LT0172["🌱 LT-0172<br/>x mod y = (x mod ekok(y, z)) mod y"]:::tohum
  LT0173["🌱 LT-0173<br/>x mod y, ekok(y, z)'ye göre değişmez"]:::tohum
  LT0175["🌱 LT-0175<br/>Toplamla EBOB'da kalanlarla çapraz simetri"]:::tohum
  LT0176["🌿 LT-0176<br/>Toplamla EBOB'da xy yerine x·(x mod (x+y))"]:::dal
  LT0177["🌱 LT-0177<br/>Öklid adımı: ebob(x, x−y) = ebob(x, min(y, x−y))"]:::tohum
  LT0178["🌿 LT-0178<br/>ebob(x, x mod y) = ebob(x, max(x,y) mod y)"]:::dal
  LT0179["🌿 LT-0179<br/>x mod max(x,y) = x mod ebob(y, max(x,y))"]:::dal
  LT0180["🌿 LT-0180<br/>Böleniyle çarpmak en küçük asal çarpanı değiştirmez"]:::dal
  LT0181["🌳 LT-0181<br/>minFac(x) = minFac(x · ebob(x, y))"]:::govde
  LT0182["🌿 LT-0182<br/>minFac(x) = minFac(x · ebob(y, minFac x))"]:::dal
  LT0183["🌿 LT-0183<br/>ebob(x, minFac y) ya 1'dir ya da asal"]:::dal
  LT0184["🌱 LT-0184<br/>ebob(x, y) ile ebob(x, y²) aynı en küçük asal çarpana sahip"]:::tohum
  LT0185["🌳 LT-0185<br/>minFac(x·y) = minFac(x · minFac y)"]:::govde
  LT0186["🌿 LT-0186<br/>Toplamın asal çarpanı: x'i böler ⇔ y'yi böler"]:::dal
  LT0187["🌿 LT-0187<br/>ebob(x, minFac y) = ebob(minFac y, x + y)"]:::dal
  LT0188["🌱 LT-0188<br/>ebob(x, 2) = ebob(x, minFac(x+2))"]:::tohum
  LT0189["🌱 LT-0189<br/>x ile x+2'nin en küçük asal çarpanları (ikiz asal yapısı)"]:::tohum
  LT0190["🌱 LT-0190<br/>EBOB, max'ın böleni"]:::tohum
  LT0191["🌱 LT-0191<br/>Max, EKOK'un böleni"]:::tohum
  LT0192["🌱 LT-0192<br/>ebob(x, y) = ebob(x, max(y, x−y))"]:::tohum
  LT0194["🌳 LT-0194<br/>Çarpım ile EKOK aynı en küçük asal çarpana sahip"]:::govde
  LT0195["🌿 LT-0195<br/>Öklid adımı: ebob(x, max x y) = ebob(x, y − x)"]:::dal
  LT0196["🌱 LT-0196<br/>x ve y, farklarına göre aynı kalanı verir (max 1 ile)"]:::tohum
  LT0197["🌱 LT-0197<br/>Asal p için φ(p) + 1 = p"]:::tohum
  LT0198["🌿 LT-0198<br/>Cesàro: ebob'a göre gruplanan toplam (range sürümü)"]:::dal
  LT0199["🌿 LT-0199<br/>Cesàro teoremi: Σ_{k≤n} F(ebob(n,k)) = Σ_{d|n} F(d)·φ(n/d)"]:::dal
  LT0200["🌱 LT-0200<br/>Pillai özdeşliği: Σ_{k≤n} ebob(n,k) = Σ_{d|n} d·φ(n/d)"]:::tohum
  LT0201["🌱 LT-0201<br/>φ*φ: Σ_{k≤n} φ(ebob(n,k)) = Σ_{d|n} φ(d)·φ(n/d)"]:::tohum
  LT0202["🌱 LT-0202<br/>Σ_{k≤n} minFac(ebob(n,k)) = Σ_{d|n} minFac(d)·φ(n/d)"]:::tohum
  LT0203["🌱 LT-0203<br/>Türetilmiş: LT-0185 + LT-0194"]:::tohum
  LT0204["🌿 LT-0204<br/>Türetilmiş: LT-0164 + LT-0067 + LT-0166"]:::dal
  LT0205["🌱 LT-0205<br/>Türetilmiş: LT-0185 + LT-0194"]:::tohum
  LT0206["🌱 LT-0206<br/>Türetilmiş: LT-0122 + LT-0165"]:::tohum
  LT0207["🌱 LT-0207<br/>Türetilmiş: LT-0185 + LT-0194"]:::tohum
  LT0208["🌱 LT-0208<br/>Türetilmiş: LT-0062 + LT-0067"]:::tohum
  LT0209["🌱 LT-0209<br/>İkili toplamların minimumu: y ile z'nin yer değiştirmesi"]:::tohum
  LT0210["🌿 LT-0210<br/>Koşulsuz toplama–kesik çıkarma birleşmesi (max biçimi)"]:::dal
  LT0211["🌱 LT-0211<br/>Toplama ile kesik farkın max ile yazılışı"]:::tohum
  LT0212["🌱 LT-0212<br/>EBOB, toplam ve büyük olanla korunur"]:::tohum
  LT0213["🌿 LT-0213<br/>Koşulsuz iç içe kesik çıkarma (min biçimi)"]:::dal
  LT0214["🌱 LT-0214<br/>Kesik farkla kırpılmış minimum"]:::tohum
  LT0215["🌱 LT-0215<br/>Üç katlı kesik farkın min biçimi"]:::tohum
  LT0216["🌱 LT-0216<br/>Türetilmiş: LT-0062 + LT-0122"]:::tohum
  LT0217["🌱 LT-0217<br/>Türetilmiş: LT-0068 + LT-0062 + LT-0176"]:::tohum
  LT0218["🌱 LT-0218<br/>Türetilmiş: LT-0068 + LT-0062 + LT-0166"]:::tohum
  LT0219["🌱 LT-0219<br/>Türetilmiş: LT-0185 + LT-0194"]:::tohum
  LT0220["🌿 LT-0220<br/>Türetilmiş: LT-0062 + LT-0068"]:::dal
  LT0221["🌿 LT-0221<br/>Türetilmiş: LT-0186 + LT-0187"]:::dal
  LT0222["🌱 LT-0222<br/>Türetilmiş: LT-0185 + LT-0194"]:::tohum
  LT0223["🌱 LT-0223<br/>Türetilmiş: LT-0067 + LT-0062 + LT-0166"]:::tohum
  LT0224["🌿 LT-0224<br/>İki yönlü kesik farkın ebob çarpımı"]:::dal
  LT0225["🌿 LT-0225<br/>Karşılıklı kesik farkların ebob çarpımı"]:::dal
  LT0226["🌿 LT-0226<br/>Türetilmiş: LT-0067 + LT-0062 + LT-0166"]:::dal
  LT0227["🌱 LT-0227<br/>Türetilmiş: LT-0185 + LT-0194"]:::tohum
  LT0228["🌱 LT-0228<br/>Türetilmiş: LT-0062 + LT-0067"]:::tohum
  LT0229["🌿 LT-0229<br/>Türetilmiş: LT-0067 + LT-0068 + LT-0204"]:::dal
  LT0230["🌱 LT-0230<br/>Türetilmiş: LT-0185 + LT-0194"]:::tohum
  LT0231["🌱 LT-0231<br/>Türetilmiş: LT-0067 + LT-0062 + LT-0176"]:::tohum
  LT0232["🌱 LT-0232<br/>Türetilmiş: LT-0185 + LT-0194"]:::tohum
  LT0233["🌱 LT-0233<br/>x · minFac y ile EKOK aynı en küçük asal çarpana sahip"]:::tohum
  LT0234["🌱 LT-0234<br/>Türetilmiş: LT-0183 + LT-0221"]:::tohum
  LT0235["🌱 LT-0235<br/>Türetilmiş: LT-0181 + LT-0194"]:::tohum
  LT0236["🌱 LT-0236<br/>Türetilmiş: LT-0181 + LT-0185"]:::tohum
  LT0237["🌱 LT-0237<br/>Türetilmiş: LT-0070 + LT-0068"]:::tohum
  LT0238["🌱 LT-0238<br/>Türetilmiş: LT-0186 + LT-0183"]:::tohum
  LT0239["🌱 LT-0239<br/>Türetilmiş: LT-0062 + LT-0176"]:::tohum
  LT0240["🌿 LT-0240<br/>Türetilmiş: LT-0067 + LT-0220"]:::dal
  LT0241["🌱 LT-0241<br/>Türetilmiş: LT-0221 + LT-0187"]:::tohum
  LT0242["🌱 LT-0242<br/>Türetilmiş: LT-0063 + LT-0210"]:::tohum
  LT0243["🌱 LT-0243<br/>Türetilmiş: LT-0067 + LT-0164"]:::tohum
  LT0244["🌱 LT-0244<br/>Türetilmiş: LT-0182 + LT-0194"]:::tohum
  LT0245["🌱 LT-0245<br/>Türetilmiş: LT-0067 + LT-0220"]:::tohum
  LT0246["🌱 LT-0246<br/>Türetilmiş: LT-0062 + LT-0166"]:::tohum
  LT0247["🌱 LT-0247<br/>Türetilmiş: LT-0181 + LT-0185"]:::tohum
  LT0248["🌿 LT-0248<br/>Türetilmiş: LT-0240 + LT-0164"]:::dal
  LT0249["🌱 LT-0249<br/>Türetilmiş: LT-0067 + LT-0165"]:::tohum
  LT0250["🌿 LT-0250<br/>x mod max(x,y) = min(x,y) mod y"]:::dal
  LT0251["🌿 LT-0251<br/>x mod min(x,y) = max(x,y) mod y"]:::dal
  LT0252["🌱 LT-0252<br/>ebob(x, x mod y) = ebob(x, x mod min(x,y))"]:::tohum
  LT0253["🌱 LT-0253<br/>min(x,y) mod y = x mod ebob(y, max(x,y))"]:::tohum
  LT0254["🌱 LT-0254<br/>Türetilmiş: LT-0182 + LT-0185"]:::tohum
  LT0255["🌱 LT-0255<br/>Türetilmiş: LT-0067 + LT-0248"]:::tohum
  LT0256["🌱 LT-0256<br/>Türetilmiş: LT-0062 + LT-0067"]:::tohum
  LT0257["🌱 LT-0257<br/>Türetilmiş: LT-0181 + LT-0194"]:::tohum
  LT0258["🌱 LT-0258<br/>Türetilmiş: LT-0007 + LT-0096"]:::tohum
  LT0259["🌱 LT-0259<br/>Türetilmiş: LT-0226 + LT-0229"]:::tohum
  LT0260["🌱 LT-0260<br/>Türetilmiş: LT-0181 + LT-0185"]:::tohum
  LT0261["🌱 LT-0261<br/>ebob(x, min(x,y)) · ebob(x, max(x,y)) = x · ebob(x,y)"]:::tohum
  LT0262["🌿 LT-0262<br/>ebob(x, min(x,y)) · ebob(y, min(x,y)) = ebob(x,y) · min(x,y)"]:::dal
  LT0263["🌱 LT-0263<br/>Türetilmiş: LT-0225 + LT-0262"]:::tohum
  LT0264["🌱 LT-0264<br/>x mod max(x,y) + x mod min(x,y) = x mod y"]:::tohum
  LT0265["🌱 LT-0265<br/>ebob(x, min(x,y)) · ebob(y, min(x,y)) · ekok(x,y) = x · y · min(x,y)"]:::tohum
  LT0266["🌱 LT-0266<br/>ebob(x, x − y) · ekok(x, min(x,y)) = x · min(x,y)"]:::tohum
  LT0267["🌱 LT-0267<br/>ebob(x, y − x) · ekok(x, max(x,y)) = x · max(x,y)"]:::tohum
  LT0001 --> LT0021
  LT0018 --> LT0022
  LT0021 --> LT0022
  LT0021 --> LT0028
  LT0021 --> LT0029
  LT0021 --> LT0030
  LT0021 --> LT0031
  LT0022 --> LT0032
  LT0028 --> LT0033
  LT0019 --> LT0045
  LT0040 --> LT0045
  LT0043 --> LT0057
  LT0011 --> LT0058
  LT0044 --> LT0058
  LT0013 --> LT0059
  LT0014 --> LT0059
  LT0015 --> LT0060
  LT0050 --> LT0060
  LT0062 --> LT0070
  LT0029 --> LT0071
  LT0063 --> LT0072
  LT0030 --> LT0072
  LT0072 --> LT0073
  LT0031 --> LT0073
  LT0065 --> LT0081
  LT0080 --> LT0081
  LT0082 --> LT0086
  LT0053 --> LT0086
  LT0082 --> LT0087
  LT0074 --> LT0087
  LT0036 --> LT0088
  LT0077 --> LT0088
  LT0018 --> LT0096
  LT0063 --> LT0096
  LT0070 --> LT0108
  LT0062 --> LT0108
  LT0027 --> LT0109
  LT0056 --> LT0109
  LT0021 --> LT0110
  LT0063 --> LT0110
  LT0067 --> LT0111
  LT0068 --> LT0111
  LT0067 --> LT0112
  LT0068 --> LT0112
  LT0068 --> LT0113
  LT0108 --> LT0113
  LT0062 --> LT0113
  LT0019 --> LT0114
  LT0080 --> LT0114
  LT0067 --> LT0114
  LT0067 --> LT0115
  LT0108 --> LT0115
  LT0049 --> LT0116
  LT0024 --> LT0116
  LT0068 --> LT0117
  LT0062 --> LT0117
  LT0068 --> LT0118
  LT0067 --> LT0118
  LT0112 --> LT0118
  LT0064 --> LT0119
  LT0068 --> LT0119
  LT0112 --> LT0119
  LT0092 --> LT0120
  LT0068 --> LT0120
  LT0112 --> LT0120
  LT0032 --> LT0121
  LT0019 --> LT0121
  LT0114 --> LT0121
  LT0062 --> LT0122
  LT0067 --> LT0122
  LT0115 --> LT0122
  LT0067 --> LT0123
  LT0122 --> LT0123
  LT0118 --> LT0124
  LT0111 --> LT0124
  LT0119 --> LT0124
  LT0068 --> LT0125
  LT0067 --> LT0125
  LT0119 --> LT0125
  LT0126 --> LT0138
  LT0127 --> LT0138
  LT0065 --> LT0139
  LT0126 --> LT0139
  LT0140 --> LT0143
  LT0140 --> LT0144
  LT0149 --> LT0152
  LT0129 --> LT0152
  LT0150 --> LT0159
  LT0151 --> LT0159
  LT0136 --> LT0160
  LT0137 --> LT0160
  LT0067 --> LT0164
  LT0062 --> LT0164
  LT0068 --> LT0164
  LT0113 --> LT0164
  LT0062 --> LT0165
  LT0070 --> LT0165
  LT0068 --> LT0165
  LT0166 --> LT0175
  LT0067 --> LT0175
  LT0122 --> LT0175
  LT0108 --> LT0176
  LT0166 --> LT0176
  LT0180 --> LT0181
  LT0180 --> LT0182
  LT0198 --> LT0199
  LT0199 --> LT0200
  LT0199 --> LT0201
  LT0199 --> LT0202
  LT0185 --> LT0203
  LT0194 --> LT0203
  LT0164 --> LT0204
  LT0067 --> LT0204
  LT0166 --> LT0204
  LT0185 --> LT0205
  LT0194 --> LT0205
  LT0122 --> LT0206
  LT0165 --> LT0206
  LT0185 --> LT0207
  LT0194 --> LT0207
  LT0062 --> LT0208
  LT0067 --> LT0208
  LT0213 --> LT0214
  LT0051 --> LT0215
  LT0062 --> LT0216
  LT0122 --> LT0216
  LT0068 --> LT0217
  LT0062 --> LT0217
  LT0176 --> LT0217
  LT0068 --> LT0218
  LT0062 --> LT0218
  LT0166 --> LT0218
  LT0185 --> LT0219
  LT0194 --> LT0219
  LT0062 --> LT0220
  LT0068 --> LT0220
  LT0186 --> LT0221
  LT0187 --> LT0221
  LT0185 --> LT0222
  LT0194 --> LT0222
  LT0067 --> LT0223
  LT0062 --> LT0223
  LT0166 --> LT0223
  LT0168 --> LT0224
  LT0195 --> LT0224
  LT0168 --> LT0225
  LT0067 --> LT0226
  LT0062 --> LT0226
  LT0166 --> LT0226
  LT0185 --> LT0227
  LT0194 --> LT0227
  LT0062 --> LT0228
  LT0067 --> LT0228
  LT0067 --> LT0229
  LT0068 --> LT0229
  LT0204 --> LT0229
  LT0185 --> LT0230
  LT0194 --> LT0230
  LT0067 --> LT0231
  LT0062 --> LT0231
  LT0176 --> LT0231
  LT0185 --> LT0232
  LT0194 --> LT0232
  LT0185 --> LT0233
  LT0194 --> LT0233
  LT0183 --> LT0234
  LT0221 --> LT0234
  LT0181 --> LT0235
  LT0194 --> LT0235
  LT0181 --> LT0236
  LT0185 --> LT0236
  LT0070 --> LT0237
  LT0068 --> LT0237
  LT0186 --> LT0238
  LT0183 --> LT0238
  LT0062 --> LT0239
  LT0176 --> LT0239
  LT0067 --> LT0240
  LT0220 --> LT0240
  LT0221 --> LT0241
  LT0187 --> LT0241
  LT0063 --> LT0242
  LT0210 --> LT0242
  LT0067 --> LT0243
  LT0164 --> LT0243
  LT0182 --> LT0244
  LT0194 --> LT0244
  LT0067 --> LT0245
  LT0220 --> LT0245
  LT0062 --> LT0246
  LT0166 --> LT0246
  LT0181 --> LT0247
  LT0185 --> LT0247
  LT0240 --> LT0248
  LT0164 --> LT0248
  LT0067 --> LT0249
  LT0165 --> LT0249
  LT0178 --> LT0252
  LT0251 --> LT0252
  LT0250 --> LT0253
  LT0179 --> LT0253
  LT0182 --> LT0254
  LT0185 --> LT0254
  LT0067 --> LT0255
  LT0248 --> LT0255
  LT0062 --> LT0256
  LT0067 --> LT0256
  LT0181 --> LT0257
  LT0194 --> LT0257
  LT0007 --> LT0258
  LT0096 --> LT0258
  LT0226 --> LT0259
  LT0229 --> LT0259
  LT0181 --> LT0260
  LT0185 --> LT0260
  LT0168 --> LT0261
  LT0195 --> LT0261
  LT0224 --> LT0261
  LT0168 --> LT0262
  LT0225 --> LT0262
  LT0225 --> LT0263
  LT0262 --> LT0263
  LT0250 --> LT0264
  LT0251 --> LT0264
  LT0262 --> LT0265
  LT0168 --> LT0266
  LT0195 --> LT0267
  classDef tohum fill:#eef7ee,stroke:#6a6
  classDef dal fill:#d9f2d9,stroke:#393
  classDef govde fill:#b5e3b5,stroke:#262,stroke-width:2px
  classDef meyve fill:#ffd9d9,stroke:#c33,stroke-width:2px
```

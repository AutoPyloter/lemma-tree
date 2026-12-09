# 🏛️ Yönetim ve Hiyerarşi

> *English: three hierarchies: (1) lemma levels Seed/Branch/Trunk/Fruit computed from the dependency graph, (2) a folder hierarchy Type/Subarea, (3) contributor roles Contributor → Gardener → Area Keeper → Founder. Decisions by lazy consensus; disputes go to the founder.*

Lemma Ağacı'nda üç ayrı hiyerarşi vardır: **lemmaların** seviyesi, **klasörlerin** düzeni ve **insanların** rolü.

## 1. Lemma seviyeleri (otomatik)

Seviye elle verilmez. `python scripts/lt.py katalog`, bağımlılık grafiğinden (`import LemmaTree....` satırları) hesaplar:

| Seviye | Koşul | Anlamı |
|---|---|---|
| 🌱 **Tohum** | Hiçbir lemma kullanmıyor | Kanıtlı, ama henüz üzerine bir şey kurulmamış |
| 🌿 **Dal** | 1–4 lemma doğrudan kullanıyor | Başka sonuçların kanıtına girmiş |
| 🌳 **Gövde** | 5+ lemma doğrudan kullanıyor | Kütüphanenin taşıyıcı parçası |
| 🍎 **Meyve** | `mathlib: upstreamed: ...` | Mathlib'e kabul edilmiş |

**Nesil:** Bir lemmanın kökten uzaklığı. Hiçbir lemmaya dayanmayan nesil 0'dır; nesil 0'a dayanan nesil 1, vb. "En derin nesil" ağacın ne kadar yükseldiğini gösterir.

Kütüphanenin asıl başarı ölçüsü lemma sayısı değil, **Dal ve Gövde sayısı** ile **nesil derinliğidir**: bunlar lemmaların gerçekten birbirine yaradığını gösterir.

## 2. Klasör hiyerarşisi

```
LemmaTree/<Tür>/<AltAlan>/LTxxxx.lean
```

- **Tür** (1. seviye): sayı sistemi ya da yapı — `Nat`, `Int`, `Rat`, `Real`, `List`, `Fib`, `Poly` …
- **Alt alan** (2. seviye): ifadede geçen işlemler — `TSub` (kesik çıkarma), `MaxMin`, `TSubMaxMin`, `Gcd`, `Mul` …
- Bir lemma, ifadesindeki **en ayırt edici işlemlerin** alanına konur. Kararsız kalınırsa en çok işlemi kapsayan alan seçilir.
- Yeni bir **Tür** açmak için "Alan önerisi" issue'su açılır ve bir Alan Bekçisi ya da Kurucu onaylar. Var olan bir türün altında yeni **alt alan** açmak serbesttir.

## 3. Roller

| Rol | Nasıl olunur | Yetki ve sorumluluk |
|---|---|---|
| 🌱 **Katkıcı** | İlk PR'ı birleşen herkes | Lemma, kanıt, araç, belge katkısı |
| 🧑‍🌾 **Bahçıvan** | 10+ birleşmiş lemma ya da kanıt iyileştirmesi + bir Bahçıvan/Kurucu önerisi | PR gözden geçirme ve onaylama, günlük aday PR'larını işleme |
| 🛡️ **Alan Bekçisi** | Bir alanda (ör. `Nat/Gcd`) sürekli katkı + Kurucu ataması | O alanın düzeninden, adlandırma tutarlılığından ve Mathlib'e taşınacak lemmaları seçmekten sorumlu |
| 🌳 **Kurucu** | Abdulkadir Özcan (@AutoPyloter) | Kuralların son sözü, rol atamaları, anlaşmazlıkların çözümü |

Roller `docs/KISILER.md`'de listelenir (ilk Bahçıvan atandığında oluşturulur).

## 4. Karar alma

- **Sessiz uzlaşı:** Bir öneri (issue/PR) 7 gün içinde gerekçeli bir itiraz almazsa kabul edilmiş sayılır.
- **Kural değişikliği:** `KURALLAR.md` değişiklikleri ayrı bir PR ile önerilir, en az 7 gün açık kalır ve Kurucu onayı gerektirir.
- **Anlaşmazlık:** Önce issue'da tartışılır; uzlaşı çıkmazsa Alan Bekçisi, o da çözemezse Kurucu karar verir.

## 5. Birleştirme (merge) kuralları

- CI yeşil olmadan hiçbir PR birleşmez.
- Lemma PR'ları için bir Bahçıvan onayı yeterlidir. Proje henüz tek kişiyken Kurucu kendi PR'larını CI yeşilse birleştirebilir.
- Araç (`scripts/`, `kesif/`) ve iş akışı (`.github/`) değişiklikleri Kurucu onayı gerektirir.
- Günlük aday PR'ları yalnızca `adaylar/`, `docs/` ve README istatistiklerini değiştirir; kütüphaneye (`LemmaTree/`) dokunmaz. Bu sınır içinde kalan PR'lar otomasyon tarafından **otomatik birleştirilir**; dışına çıkan PR bekletilir. Kütüphaneye terfi ise her zaman ayrı bir PR ile ve insan (Bahçıvan/Kurucu) kararıyla yapılır.
- **İstisna — türetme otomasyonu (`turetme.yml`, 6 saatte bir):** yalnızca mevcut lemmaların `.trans` zinciriyle kanıtlanan, kütüphane olmadan standart taktiklerle kanıtlanamayan, Mathlib'de `exact?` ile bulunamayan, basit bir terimin kılığı olmayan ve kütüphanedekilerin (değişken sırası/değişmelilik farkıyla) kopyası olmayan en fazla 2 lemmayı ekleyebilir. Eklenen her dosya aynı işte `lake build` ile derlenir; mevcut lemma dosyasına dokunan tur iptal edilir. Bu lemmalar `method: turetme-motoru` ve `otomatik` etiketiyle işaretlenir; Bahçıvanlar beğenmediklerini silebilir (ID'leri rezerve kalır).

## 6. Mathlib'e katkı

Bir lemma 🌳 Gövde olduğunda ya da bir Alan Bekçisi önerdiğinde Mathlib'e taşınmaya aday olur. Mathlib'in [katkı süreci](https://leanprover-community.github.io/contribute/index.html) izlenir, PR bağlantısı üst bilgiye `mathlib: pr: <bağlantı>` olarak yazılır, kabul edilince `mathlib: upstreamed: <Mathlib adı>` olur. Lemma bizde silinmez; 🍎 Meyve olarak kalır ve ID'si korunur.

# Lemma Ağacı

> Otomatik üretilir. Ok yönü: **kullanılan → kullanan**. Kökler (nesil 0) solda.

**33** lemma · **1** katkıcı · en derin nesil: **3** · 🍎 Meyve: **0** · 🌳 Gövde: **1** · 🌿 Dal: **4** · 🌱 Tohum: **28**

```mermaid
graph LR
  LT0001["🌿 LT-0001<br/>Ardışık kesik farkların toplamı"]:::dal
  LT0002["🌱 LT-0002<br/>Kesik fark artı maksimum"]:::tohum
  LT0003["🌱 LT-0003<br/>Kesik fark artı minimum"]:::tohum
  LT0004["🌱 LT-0004<br/>y ile z'nin yer değiştirmesi altında değişmezlik"]:::tohum
  LT0005["🌱 LT-0005<br/>Kesik farkın minimumu"]:::tohum
  LT0006["🌱 LT-0006<br/>Minimumu kaydırma"]:::tohum
  LT0007["🌱 LT-0007<br/>Maksimumu kaydırma"]:::tohum
  LT0008["🌱 LT-0008<br/>Toplamın maksimumunu dışarı alma"]:::tohum
  LT0009["🌱 LT-0009<br/>Kesik farkı toplamın içine alma"]:::tohum
  LT0010["🌱 LT-0010<br/>İç içe kesik fark"]:::tohum
  LT0011["🌱 LT-0011<br/>Maksimumdan çıkarma"]:::tohum
  LT0012["🌱 LT-0012<br/>Minimumu kesik farkla yazma"]:::tohum
  LT0013["🌱 LT-0013<br/>Kıstırma (clamp) — toplam biçimi"]:::tohum
  LT0014["🌱 LT-0014<br/>Kıstırma (clamp) — sıra değişimi"]:::tohum
  LT0015["🌱 LT-0015<br/>Alttan kıstırma"]:::tohum
  LT0016["🌱 LT-0016<br/>x ile y arasında gizli simetri"]:::tohum
  LT0017["🌱 LT-0017<br/>İki katın kesik farkı"]:::tohum
  LT0018["🌿 LT-0018<br/>Mutlak fark: toplam = maksimum"]:::dal
  LT0019["🌱 LT-0019<br/>Maksimum = toplam eksi minimum"]:::tohum
  LT0020["🌱 LT-0020<br/>İki yönlü kesik farktan biri sıfırdır"]:::tohum
  LT0021["🌳 LT-0021<br/>Mutlak fark = maksimum eksi minimum"]:::govde
  LT0022["🌿 LT-0022<br/>İki yönlü farkların maksimumu"]:::dal
  LT0023["🌱 LT-0023<br/>Çapraz simetri: x·min(y, yz) = y·min(x, xz)"]:::tohum
  LT0024["🌱 LT-0024<br/>x ile kırpılınca min(y,z) yerine y·z"]:::tohum
  LT0025["🌱 LT-0025<br/>Çift kırpmada çarpanı değiştirme"]:::tohum
  LT0026["🌱 LT-0026<br/>Ortak eksilenli farkların minimumu"]:::tohum
  LT0027["🌱 LT-0027<br/>Çarpımla kırpılan farkı dışarı alma"]:::tohum
  LT0028["🌿 LT-0028<br/>Mutlak fark için üçgen eşitsizliği"]:::dal
  LT0029["🌱 LT-0029<br/>Mutlak fark sıfırsa sayılar eşittir"]:::tohum
  LT0030["🌱 LT-0030<br/>Mutlak fark ötelemeyle değişmez"]:::tohum
  LT0031["🌱 LT-0031<br/>Mutlak fark büyük sayıyı aşamaz"]:::tohum
  LT0032["🌱 LT-0032<br/>İki yönlü farkların maksimumu artı minimum = maksimum"]:::tohum
  LT0033["🌱 LT-0033<br/>Dört nokta için üçgen eşitsizliği"]:::tohum
  LT0001 --> LT0021
  LT0018 --> LT0022
  LT0021 --> LT0022
  LT0021 --> LT0028
  LT0021 --> LT0029
  LT0021 --> LT0030
  LT0021 --> LT0031
  LT0022 --> LT0032
  LT0028 --> LT0033
  classDef tohum fill:#eef7ee,stroke:#6a6
  classDef dal fill:#d9f2d9,stroke:#393
  classDef govde fill:#b5e3b5,stroke:#262,stroke-width:2px
  classDef meyve fill:#ffd9d9,stroke:#c33,stroke-width:2px
```

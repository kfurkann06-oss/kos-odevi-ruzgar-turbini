# Kod Kontrol Föyü

Bu föy, kodu MATLAB'da adım adım çalıştırıp her ekranda **neye bakılacağını** gösteriyor. Her kutunun yanındaki değeri ekrandakiyle karşılaştır. Tutuyorsa ✔ koy, tutmuyorsa ✘ koy ve ekranda ne yazdığını not et. Kutuları bir kâğıda ya da telefona işaretlemen yeterli.

Toplam süre: **yaklaşık 20 dakika.**

> **Küçük farklar sorun değil:** Son hanedeki küçük farklar (ör. 1.25 yerine 1.26) önemsiz. Sorun sayılan durumlar şunlar:
> - kırmızı hata yazısı çıkması,
> - **KALDI** ya da **TUTMADI** yazması,
> - bir sayının yazılandan belirgin şekilde farklı olması.

---

## 0. Hazırlık

- [ ] Depo sayfasında yeşil **`<> Code`** → **Download ZIP**'e tıkla.
- [ ] İnen ZIP'e sağ tıkla → **Tümünü ayıkla…** → **Ayıkla**.
- [ ] MATLAB'ı aç. İlk açılış 1–2 dakika sürebilir.

MATLAB penceresinde üç bölüm var:

| Bölüm | Nerede | Ne işe yarar |
|---|---|---|
| **Current Folder** | Solda | Hangi klasördeysen oradaki dosyalar |
| **Command Window** | Ortada / altta, `>>` işaretli satır | Komutları buraya yazacağız |
| **Workspace** | Sağda | Değişkenler; bizim için önemsiz |

> Command Window görünmüyorsa: üstteki **HOME** sekmesi → **Layout** → **Default**.

- [ ] Araç çubuğunun altındaki adres çubuğunun solunda **klasör simgesi** (Browse for folder) var. Ona tıkla.
- [ ] Ayıkladığın klasörün içindeki **`matlab`** klasörünü seç → **Klasör Seç**.
- [ ] **Bak:** Soldaki Current Folder'da şu 8 dosya görünmeli:
  `analiz.m`, `arayuz.m`, `kontrol.m`, `kutuplar.m`, `model_parametreleri.m`, `olcum.m`, `ruzgar_testi.m`, `simule.m`

Görünüyorsa doğru yerdesin. Görünmüyorsa yanlış klasördesin; bu adımı tekrarla.

---

## 1. Otomatik test: `kontrol`

- [ ] Command Window'a tıkla, `kontrol` yaz, **Enter**'a bas.
- [ ] **Bak:** En üstte `MATLAB surumu: ...` satırı var. Bu satırı not et (ör. `9.14.0 (R2023a)`).
- [ ] **Bak:** Altında 21 satır var, her satırın **en sağında** `GECTI` yazmalı.
- [ ] **Bak:** En altta tam olarak şu satır olmalı:
  ```
  21 testten 21 tanesi GECTI -> HEPSI TAMAM.
  ```
- [ ] 📸 **Ekran görüntüsü 1:** Command Window, 21 satır ve son satır görünecek şekilde.

Burada KALDI varsa sonraki adımlara geçmeden bana gönder. Sorunun kaynağı bu ekrandan bulunur.

---

## 2. Bütün analizler: `analiz`

- [ ] Command Window'a `analiz` yaz, **Enter**'a bas.
- [ ] 10–60 saniye bekle. Ekran temizlenip yazılar akar ve **5 grafik penceresi** açılır. Toolbox varsa 6 pencere açılır.
- [ ] **Bak:** En altta `Bitti. Grafikler: ...` yazmalı.

Şimdi Command Window'u **yukarı kaydır** ve bölümleri tek tek kontrol et.

### 2.1 — `1) PARAMETRELER`
- [ ] `Acik cevrim paydasi D(s) = 0.002 s^4 + 0.067 s^3 + 0.615 s^2 + 1.550 s + 1`
- [ ] `Acik cevrim kutuplari: [-20 -10 -2.5 -1]`

### 2.2 — `2) SADECE P: KALICI HATA TABLOSU`

| KA | Kalıcı gerilim | Kalıcı hata | Aşım | Oturma | ✔/✘ |
|---|---|---|---|---|---|
| 1 | 0.500 pu (200 V) | 50.0 % | ≈ 5.1 % | ≈ 2.86 s | |
| 2 | 0.667 pu (267 V) | 33.3 % | ≈ 16.6 % | ≈ 3.22 s | |
| 5 | 0.833 pu (333 V) | 16.7 % | ≈ 46.6 % | ≈ 4.9 s | |
| 10 | 0.909 pu (364 V) | 9.1 % | ≈ 82.7 % | ≈ 19.08 s | |

### 2.3 — `3) ROUTH KARARLILIK ANALIZI`
- [ ] `s^4 + 33.5 s^3 + 307.5 s^2 + 775 s + 500(1+KA) = 0`
- [ ] `b1 = 284.37`
- [ ] `KA < 12.16`
- [ ] `s = +-j4.81 rad/s`
- [ ] `en sagdaki kok` satırında gerçel kısım ≈ `0.0000`
- [ ] Son satır: `>> 12.16 ve 4.81 elle yapilan Routh hesabiyla AYNI.` ("DIKKAT" yazmamalı)

### 2.4 — `4) KOK YER`
- [ ] KA = 10 kutupları arasında **−0.20 ± 4.48j** civarında bir çift olmalı.

### 2.5 — `5) SADECE P BASAMAK CEVABI`
- [ ] `KA = 10: tepe ≈ 1.66 pu (≈ 664 V), son deger 0.909 pu (364 V)`

### 2.6 — `6) PID (Kp = 1, Ki = 0.25, Kd = 0.28, KA = 10)`
- [ ] Kutuplar yaklaşık: **−24.1**, **−3.51**, **−2.82 ± 7.13j**, **−0.25**. Sırası farklı olabilir.
- [ ] `PID sifirlari: [-3.3 -0.27]` civarı
- [ ] `>> Butun kutuplar solda: sistem KARARLI.`
- [ ] Karşılaştırma tablosu:

| Ölçü | Sadece P | PID | ✔/✘ |
|---|---|---|---|
| Kalıcı gerilim | 0.909 pu | 1.000 pu | |
| En yüksek değer | ≈ 1.661 pu | ≈ 1.006 pu | |
| Aşım | ≈ 82.7 % | ≈ 0.60 % | |
| Oturma süresi | ≈ 19.08 s | ≈ 1.25 s | |
| Kalıcı hata | 9.1 % | 0.00 % | |

### 2.7 — `7) RUZGAR TESTI`

| Durum | En büyük sapma | Sonunda | ✔/✘ |
|---|---|---|---|
| Kontrolcu yok | ≈ +5.96 % (+23.8 V) | düzelmiyor | |
| Sadece P | ≈ +0.90 % | ≈ 0.915 pu (öncesi 0.909) | |
| PID | ≈ +0.54 % (+2.2 V) | ≈ 0.39 s'de ±%0.5 içine | |

### 2.8 — `8) PARAMETRE ANALIZI`
18 satır var. Şu dördüne bakmak yeterli:
- [ ] `Generator tauG 1` satırı (ortadaki/nominal): aşım ≈ %0.60, oturma ≈ 1.25 s, sapma ≈ 0.54 %, toparlanma ≈ 0.39 s
- [ ] `Uyartici tauE 0.8`: aşım ≈ **%10.65** (hedefin biraz üstü, bu beklenen bir sonuç)
- [ ] `Turev Kd 0.1`: aşım ≈ **%40.17**
- [ ] `Integral Ki 0`: aşım sütununda `kalici hata %9.1`, son sütunda `geri donmuyor (kalici hata)`

### 2.9 — `9) HEDEFLER TUTTU MU?`
- [ ] 5 satırın hepsinin sonunda **TUTTU** yazmalı.

### 2.10 — `10) ...`
İki durumdan biri çıkar, ikisi de normal:
- **Toolbox varsa:** `margin(): kazanc payi ≈ 12.157`. Bu, Routh'taki KA sınırıyla aynı sayıdır. Ayrıca Sadece P aşımı ≈ 82.7 %, PID aşımı ≈ 0.6 % olmalı.
- **Toolbox yoksa:** `Control System Toolbox bulunamadi: capraz kontrol atlandi.`

- [ ] Hangisi çıktığını not et.

### 2.11 — Grafik pencereleri
Açılan pencerelere tek tek tıklayıp bak:
- [ ] **Kok yer:** Mavi noktalı eğriler, 4 kırmızı ×, sanal eksende 2 yeşil nokta, turuncu kareler.
- [ ] **Sadece P:** Yeşil eğri (KA=2) ve kırmızı eğri (KA=10). Kırmızı eğri 1.6'nın üstüne çıkıp sallanıyor.
- [ ] **P ve PID:** Mavi PID eğrisi hızla 1'e çıkıp orada düz kalıyor.
- [ ] **Ruzgar:** Gri kesikli çizgi (kontrolsüz) 1.06'ya kadar çıkıyor. Mavi PID çizgisi küçük bir tepe yapıp 1'e dönüyor.
- [ ] **Parametre analizi:** 4 küçük grafik var, her birinde 3 renkli eğri.

Sonra kaydedilen dosyalara bak:
- [ ] Current Folder'da yeni bir **`grafikler`** klasörü oluştu. Çift tıkla, içinde PNG dosyaları olmalı: `1_kok_yer.png` … `6_parametre_analizi.png`.

📸 **Ekran görüntüsü 2:** Command Window'da `6)`, `7)` ve `9)` bölümleri. Gerekirse 2–3 parça halinde al.

> Current Folder'da `grafikler` klasörüne girdiysen geri çık. Klasörü sağ tıklayıp **Open**, sonra üstteki geri okuyla `matlab` klasörüne dön. Yoksa sonraki komut çalışmaz.

---

## 3. Arayüz: `arayuz`

- [ ] Command Window'a `arayuz` yaz, **Enter**'a bas. Yeni ve büyük bir pencere açılır.
- [ ] **Bak — açılış hali:**
  - Solda **Kontrolcu** kutusunda **PID** seçili.
  - Altında 5 kaydırıcı var: KA 10.00, Kp 1.00, Ki 0.25, Kd 0.28, Ruzgar artisi 2.0.
  - Sağda 2 grafik var.
  - Sol alttaki **Olcumler** kutusunda şunlar yazmalı:
    ```
    Kalici deger : 1.000 pu (400 V)
    Asim         : %0.6
    Oturma (%2)  : 1.25 s   (±0.01 olabilir)
    Ruzgar sapma : +%0.54
    Toparlanma   : 0.39 s (+-%0.5)
    Kararli mi?  : EVET
    Kutuplar: ...
    ```
- [ ] 📸 **Ekran görüntüsü 3:** Pencerenin tamamı, bu açılış halindeyken. **Bu görüntü rapora girecek.**

Şimdi şu 5 denemeyi yap. Her denemede ne görmen gerektiği yazıyor:

| # | Ne yap | Ne görmelisin | ✔/✘ |
|---|---|---|---|
| A | **Sadece P (KA)** seçeneğine tıkla | Kp, Ki, Kd kaydırıcıları soluklaşır. Ölçümlerde: Kalici deger **0.909 pu (364 V)**, Asim **≈ %82.7**. Üst grafik çok salınıyor. | |
| B | Sadece P seçiliyken **KA** kaydırıcısını sağa, **13'ün üstüne** çek | Üst grafik başlığı kırmızı: **KARARSIZ: gerilim buyuyerek salinir**. Ölçümlerde: **Kararli mi? : HAYIR** | |
| C | KA'yı **12'ye** geri çek | Tekrar **EVET** olur, ama grafik çok uzun süre salınır. | |
| D | **Onerilen degerlere don** düğmesine bas, sonra **Ki**'yi en sola (0'a) çek | Üst grafik 1'in altında, **0.909**'da kalır. Ölçümlerde Toparlanma satırı kaybolur. | |
| E | **Onerilen degerlere don**'a bas, sonra **Ruzgar artisi**'ni 4'e çek | Alt grafikte gri çizgi daha yükseğe (≈ 1.12) çıkar. Ölçümlerde Ruzgar sapma **≈ +%1.07**. | |

- [ ] En son **Onerilen degerlere don**'a basıp pencereyi kapat.

---

## 4. Bana gönderilecekler

- [ ] 📸 1: `kontrol` sonucu
- [ ] 📸 2: `analiz` sonucu (6, 7, 9. bölümler)
- [ ] 📸 3: arayüz penceresi (önerilen değerlerde)
- [ ] MATLAB sürümü (`kontrol` çıktısının ilk satırı)
- [ ] 2.10'da toolbox var mı yok mu
- [ ] ✘ koyduğun satırlar varsa: hangi satır, ekranda ne yazıyor

Bonus: `matlab/grafikler` klasörünü zipleyip gönderirsen grafikleri doğrudan rapora koyarız.

## Hata çıkarsa

| Görülen | Ne yapmalı |
|---|---|
| `Undefined function or variable 'kontrol'` (veya analiz / arayuz) | Yanlış klasördesin. 0. adımın son kısmını tekrarla. |
| `arayuz` yazınca kırmızı hata, ama `kontrol` ve `analiz` çalıştı | Muhtemelen MATLAB sürümü eski. Hatanın ekran görüntüsünü ve sürümü gönder. |
| Herhangi bir kırmızı hata | Hata yazısının tamamını gösteren ekran görüntüsünü gönder. Başka bir şey yapmana gerek yok. |

Teşekkürler! 🙏

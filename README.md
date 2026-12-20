# Rüzgâr Türbininde Gerilim Sabitleme Kontrolü — KOS Ödevi

Bu depoda ödevin MATLAB kodu, raporu ve PDF'leri var. Aşağıdaki adımlar kodu MATLAB'da çalıştırıp sonuçları almayı anlatıyor. Toplam **10–15 dakika** sürer.

> 👉 **Adım adım kontrol föyü:** [KONTROL-FOYU.md](KONTROL-FOYU.md). Bu dosyada her ekranda neye bakacağın, beklenen sayılarla birlikte satır satır yazıyor. Föyü takip etmen en iyisi. Aşağıdaki kısa yol da iş görür.

---

## 1. Dosyaları indir

1. Bu sayfanın üstündeki yeşil **`<> Code`** düğmesine tıkla.
2. Açılan menünün en altındaki **Download ZIP**'e tıkla. Bir ZIP dosyası iner.
3. **İndirilenler** klasöründe ZIP dosyasına sağ tıkla, **Tümünü ayıkla…**'yı seç, sonra **Ayıkla**'ya tıkla.
4. Ayıklanan klasörün içinde `matlab` adında bir klasör olacak. Kod onun içinde.

> Önemli: `matlab` klasöründeki dosyaların hepsi **aynı klasörde** durmalı, çünkü birbirlerini kullanıyorlar. Dosyaları tek tek başka yere taşıma.

## 2. MATLAB'da klasörü aç

1. MATLAB'ı aç.
2. Pencerenin üst kısmında, araç çubuğunun hemen altında bir **adres çubuğu** var. Bu, şu an hangi klasörde olduğunu gösteriyor.
3. Adres çubuğunun solundaki **klasör simgesine** (Browse for folder) tıkla, ayıkladığın yerdeki `matlab` klasörünü seç ve **Klasör Seç**'e tıkla.
4. Soldaki **Current Folder** panelinde şu dosyaları görmelisin: `kontrol.m`, `analiz.m`, `arayuz.m`, `simule.m` …

Bu dosyaları görüyorsan doğru yerdesin.

## 3. Üç komutu sırayla çalıştır

Komutları pencerenin ortasındaki veya altındaki **Command Window**'a yazacaksın. Satır `>>` ile başlıyor. Her komuttan sonra **Enter**'a bas.

### a) `kontrol`

```
kontrol
```

Kodun doğru hesap yapıp yapmadığını otomatik test eder. Birkaç saniye sürer. Ekrana 21 satır yazılır. Her satırın sonunda **GECTI** ya da **KALDI** yazar. En altta şuna benzer bir satır çıkar:

```
21 testten 21 tanesi GECTI -> HEPSI TAMAM.
```

📸 **Bu ekranın görüntüsünü al.**

### b) `analiz`

```
analiz
```

Bütün hesapları yapar ve grafikleri çizer. 10–30 saniye sürebilir. Birkaç grafik penceresi açılır, Command Window'a da sonuç tabloları yazılır. Grafikler ayrıca `matlab/grafikler/` klasörüne PNG olarak kaydedilir.

📸 Command Window'daki yazıların **ekran görüntüsünü al.** Yazılar uzunsa kaydırıp birkaç görüntü alabilirsin.

### c) `arayuz`

```
arayuz
```

Kaydırıcılı bir pencere açılır. Kaydırıcıları oynattıkça grafikler değişir. Birkaç şey dene:

- **Sadece P (KA)** seçeneğini seçip **KA**'yı 12'nin üstüne çıkar. Başlıkta "KARARSIZ" yazmalı.
- **PID**'ye geri dön, **Ki**'yi 0'a çek. Gerilim 1'in altında kalmalı.
- **Önerilen degerlere don** düğmesine bas.

📸 **Önerilen değerlerdeyken** pencerenin ekran görüntüsünü al. Bu görüntü rapora girecek.

## 4. Sonuçları sakla

- 3 ekran görüntüsü (rapora ve sunuma girecek).
- MATLAB sürümü: Command Window'a `version` yaz, çıkan satırı not al.
- `matlab/grafikler/` klasöründeki PNG'ler: rapordaki şekillerle değiştirilebilir.

## Hata çıkarsa

Panik yok. Kırmızı hata yazısının **ekran görüntüsünü** al ve `version` çıktısını not et. Hata bunlarla bulunup düzeltilir, düzeltilmiş kod buraya tekrar yüklenir.

Sık karşılaşılan iki durum:

| Görülen | Sebebi | Çözüm |
|---|---|---|
| `Undefined function or variable 'kontrol'` | MATLAB yanlış klasörde | 2. adımı tekrar yap, Current Folder'da `kontrol.m` görünmeli |
| `arayuz` açılmıyor, diğer ikisi çalışıyor | MATLAB sürümü eski (R2018a'dan önce) | `version` çıktısını not al; arayüz eski sürüme uyarlanabilir |

---

## Depoda neler var?

| Dosya / klasör | Ne |
|---|---|
| `matlab/` | MATLAB kodu (yukarıdaki adımlar). Ayrıntılı teknik açıklama `matlab/README.md` içinde |
| `gerilim-kontrolu-rapor.pdf` | Proje raporu, sunum sürümü (16 sayfa) |
| `gerilim-kontrolu-rapor.html` | Aynı raporun HTML hali |
| `rapor/kos-odevi-rapor.docx` | Word raporu (şekiller `rapor/sekiller/` içinde) |
| `gerilim-kontrolu-kisim1-4.pdf` | Kısım 1–4'ün sade, adım adım anlatımı (17 sayfa) |
| `gerilim-kontrolu.html` | Tarayıcıda açılan etkileşimli sürüm, kaydırıcılı. İndirip çift tıkla; MATLAB gerekmez |
| `literatur.md` | Literatür taraması (makaleler grupça kontrol ediliyor) |

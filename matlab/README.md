# MATLAB kodu — Rüzgâr türbininde gerilim sabitleme kontrolü (Kısım 5–6)

## Nasıl çalıştırılır?

1. Bu `matlab` klasörünün **tamamını** bilgisayara kopyala (dosyalar birbirini çağırıyor, hepsi aynı klasörde olmalı).
2. MATLAB'ı aç. Üstteki **Current Folder** kısmından bu klasöre gir.
3. Komut penceresine yaz:
   - **Önce `kontrol`** → 21 test çalışır, her satırda GECTI ya da KALDI yazar (birkaç saniye sürer). Hepsi GECTI ise hesaplar doğru demektir. KALDI varsa ekran görüntüsünü al.
   - `analiz` → bütün hesaplar (parametre analizi dahil) komut penceresine yazılır, 5 grafik `grafikler/` klasörüne PNG olarak kaydedilir (toolbox varsa 6.sı da).
   - `arayuz` → kaydırıcılı arayüz açılır. Kaydırıcıyı oynatınca grafikler hemen değişir.

## MATLAB sürümü ve toolbox

| Gereken | Neden |
|---|---|
| **MATLAB R2018a veya daha yenisi** (R2019b+ önerilir) | Arayüz `uifigure`, `uislider`, `uiaxes` kullanıyor. Script içinde yerel fonksiyon var (R2016b+). |
| **Toolbox gerekmez** | Simülasyon temel MATLAB'daki `expm` ile, kutuplar `roots` ile hesaplanıyor. |
| Control System Toolbox (isteğe bağlı) | Varsa `analiz.m` en sonda aynı sonuçları `tf`, `feedback`, `stepinfo`, `margin`, `rlocus`, `pole` ile ikinci kez hesaplar ve `rlocus` grafiğini (`7_rlocus_toolbox.png`) çizer. Yoksa bu bölümü atlar, gerisi çalışır. |

Dosyalarda Türkçe karakter yok (ş, ğ, ı, ö, ü, ç yerine s, g, i, o, u, c). Böylece her MATLAB sürümünde ve her Windows dil ayarında bozulmadan açılır.

## Dosyalar

| Dosya | Ne yapar? |
|---|---|
| `model_parametreleri.m` | Bütün parametreler tek yerde (zaman sabitleri, kazançlar, önerilen PID, hedefler). Bir değeri değiştirmek için sadece burayı düzenle. |
| `simule.m` | Zaman cevabını hesaplar (çalıştırma veya rüzgâr testi). P, PID veya kontrolcüsüz. |
| `kutuplar.m` | Karakteristik denklemi kurar, kapalı çevrim kutuplarını bulur. |
| `olcum.m` | Aşım, oturma süresi (%2) ve kalıcı değeri ölçer. |
| `ruzgar_testi.m` | Gerilim otururken rüzgâr birden artınca sapmayı ve toparlanma süresini ölçer. |
| `kontrol.m` | Otomatik test: hesapları beklenen değerlerle karşılaştırır (GECTI / KALDI). |
| `analiz.m` | Raporun bütün sayılarını ve grafiklerini üretir (aşağıdaki tablo). |
| `arayuz.m` | Parametre değiştirme arayüzü (K<sub>A</sub>, K<sub>p</sub>, K<sub>i</sub>, K<sub>d</sub>, Δv kaydırıcıları). |

## `analiz` çalışınca ne görmelisin?

Bu sayılar HTML dosyasıyla (`gerilim-kontrolu.html`) aynı. Claude bu bilgisayarda MATLAB olmadığı için kodu **MATLAB'da çalıştıramadı**. Aynı algoritmayı satır satır JavaScript'e (node.js) çevirip çalıştırdı ve aşağıdaki sayıları aldı. MATLAB'da da bunlar çıkmalı (son basamakta ±1 fark olabilir):

| Ne | Beklenen |
|---|---|
| Açık çevrim paydası | 0,002 s⁴ + 0,067 s³ + 0,615 s² + 1,55 s + 1 |
| Routh sınırı | K<sub>A</sub> < 12,16, sınırda s = ±j4,81 |
| Sadece P, K<sub>A</sub> = 1 / 2 / 5 / 10: aşım | %5,1 / %16,6 / %46,6 / %82,7 |
| Sadece P, K<sub>A</sub> = 10: oturma | ≈ 19,1 s, kalıcı gerilim 0,909 pu (364 V) |
| PID kutupları | −24,10; −3,51; −2,82 ± j7,13; −0,25 |
| PID: aşım / oturma / kalıcı hata | %0,60 / 1,25 s / 0 |
| Rüzgâr +2 m/s: kontrolsüz / P / PID sapma | %5,96 (10 s sonunda, sonra %6'ya gider) / %0,90 / %0,54 |
| PID toparlanma (±%0,5) | 0,39 s |
| Hedefler | 5'i de TUTTU |

### Parametre analizi (analiz.m, 8. bölüm; rapordaki Tablo 6.3)

Bir parametre değişir, ötekiler nominalde kalır. Grafik: `6_parametre_analizi.png` (τ<sub>G</sub>, τ<sub>E</sub>, K<sub>d</sub>, K<sub>i</sub> için 2×2).

| Parametre | Değer | Aşım | Oturma | Rüzgâr sapması | Toparlanma |
|---|---|---|---|---|---|
| τ<sub>G</sub> | 0,5 / **1** / 2 s | %0,1 / %0,6 / %4,8 | 1,45 / 1,25 / 1,69 s | %0,40 / %0,54 / %0,75 | bant dışına çıkmıyor / 0,39 / 0,98 s |
| τ<sub>E</sub> | 0,2 / **0,4** / 0,8 s | %0,1 / %0,6 / %10,7 | 1,36 / 1,25 / 1,45 s | %0,41 / %0,54 / %0,72 | çıkmıyor / 0,39 / 0,76 s |
| K<sub>A</sub> | 5 / **10** / 15 | %0 / %0,6 / %3,5 | 5,46 / 1,25 / 2,08 s | %0,78 / %0,54 / %0,44 | 3,87 / 0,39 s / çıkmıyor |
| K<sub>d</sub> | 0,1 / **0,28** / 0,5 | %40,2 / %0,6 / %3,4 | 4,26 / 1,25 / 5,71 s | %0,72 / %0,54 / %0,42 | 0,64 / 0,39 s / çıkmıyor |
| K<sub>i</sub> | 0 / **0,25** / 0,6 | kalıcı hata %9,1 / %0,6 / %9,7 | – / 1,25 / 3,81 s | %0,54 (üçünde de) | geri dönmüyor / 0,39 / 0,39 s |
| Δv | 1 / **2** / 4 m/s | – | – | %0,27 / %0,54 / %1,07 | çıkmıyor / 0,39 / 3,88 s |

Farklı bir sayı çıkarsa veya hata verirse: hata mesajını ve MATLAB sürümünü (`version` komutu) not al; düzeltme bunlarla yapılır.

## Arayüzde denenecekler

- **Sadece P** seç, K<sub>A</sub>'yı 12,16'nın üstüne çıkar → "KARARSIZ" yazar, gerilim büyüyerek salınır (Routh sonucu).
- PID'de **K<sub>i</sub> = 0** yap → kalıcı hata geri gelir.
- **K<sub>d</sub> = 0** yap → aşım ve salınım artar.
- **Δv**'yi 0–4 m/s arasında değiştir → rüzgâr ne kadar büyükse sapma o kadar büyük, ama PID'de hep %2'nin altında.

## Modelin özeti

```
Vref -->(+)--> [PID] --> [KA/(0,1s+1)] --> [1/(0,4s+1)] --> [1/(s+1)] --(+)--> Vt
         ^-                yükselteç         uyartıcı        generatör   ^+
         |                                                               |
         +---------------- [1/(0,05s+1)] sensör <------------------------+
                                                     rüzgâr Δv --> [0,03/(2s+1)]
```

PID'nin türev kısmı hatanın değil **ölçülen gerilimin** türevini alıyor (u = K<sub>p</sub>·e + K<sub>i</sub>∫e − K<sub>d</sub>·dV<sub>s</sub>/dt). Böylece referans bir anda değişince kontrolcü ani bir sıçrama ("türev vuruşu") yapmıyor. Kutuplar bundan etkilenmez, sadece çalıştırma cevabının şekli etkilenir.

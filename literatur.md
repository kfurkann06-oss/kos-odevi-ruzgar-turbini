---
type: calisma
tags: [proje, ders, calisma]
area: [proje, ders]
proje: "[[kontrol-sistemleri-odevi]]"
created: 2026-12-20
updated: 2026-12-20
---

# KOS ödevi — Literatür (Kısım 7)

> [!warning] Bu liste yapay zeka (Claude) tarafından hazırlandı. Her makaleyi AÇIP KONTROL EDİN.
> Hoca derste "yapay zekaya en az güveneceğiniz alan kaynakçadır" dedi. Claude her makaleyi 2026-12-20'de web aramasıyla aradı ve bir **yayıncı/DOI kaydı veya üniversite arşivi kaydı** bulduklarını listeye koydu. Bulamadığı hiçbir makale listede yok.
> **Ama** Claude makalelerin çoğunun **tam metnini okumadı**; "yöntem" ve "sonuç" sütunları makalenin **özetinden (abstract)** alındı. Bu yüzden:
> 1. Her makalenin DOI linkine tıklayın, başlık, yazar, yıl ve dergi doğru mu bakın.
> 2. Makaleyi indirin (okul ağından IEEE Xplore / ScienceDirect açılır), özetini ve sonuç bölümünü okuyun. Yöntem ve sonuç cümlesi makaleyle uyuşuyor mu kontrol edin.
> 3. Kontrol ettiğiniz satırın "Kontrol" sütununa adınızı yazın. Rapora sadece kontrol edilmiş makaleler girsin.
> 4. Grupta bölüşün: kişi başı ~10 makale.

**Toplam: 29 makale** (hocanın istediği en az 20). Fazlası, kontrol sırasında çıkarılacak olursa yedek olsun diye.

**Gruplar:**
- **A. AVR'de PID ayarı (optimizasyonla):** [3]–[15]. Bizim modelimizle aynı tip AVR (yükselteç + uyartıcı + generatör + sensör, hepsi 1. dereceden) üzerinde PID kazançlarını bulan çalışmalar.
- **B. AVR'de kesirli dereceli ve gelişmiş kontrolcüler:** [16]–[21].
- **C. Rüzgâr türbininde gerilim kontrolü ve generatörler:** [22]–[28].
- **D. PID'nin temelleri:** [29]–[31].

Numaralar Word raporundaki kaynakçayla aynıdır: **[1] H. Saadat, *Power System Analysis*** (ders kitabı, model değerlerinin kaynağı) ve **[2] B. C. Kuo, *Otomatik Kontrol Sistemleri*** (Türkçe çeviri) ana oturumun rapor iskeletinden geldi; bu 29 makale [3]–[31] arasıdır. İki kitap 29'a **sayılmadı**.

---

## A. AVR'de PID ayarı

| # | Yazar(lar), yıl | Başlık | Dergi | DOI / link | Yöntem | Sonuç (özetten) | Kontrol |
|---|---|---|---|---|---|---|---|
| 3 | Z.-L. Gaing, 2004 | A particle swarm optimization approach for optimum design of PID controller in AVR system | IEEE Trans. Energy Conversion 19(2), 384–391 | [10.1109/TEC.2003.821821](https://doi.org/10.1109/TEC.2003.821821) | Parçacık sürü optimizasyonu (PSO) ile AVR'nin PID kazançlarını arıyor, yeni bir zaman-bölgesi performans ölçütü tanımlıyor | PSO-PID, genetik algoritmayla (GA) ayarlanan PID'den daha iyi basamak cevabı veriyor ve daha verimli arıyor. Bu alanda en çok atıf alan temel makale | |
| 4 | H. Gozde, M. C. Taplamacioglu, 2011 | Comparative performance analysis of artificial bee colony algorithm for automatic voltage regulator (AVR) system | J. Franklin Institute 348(8), 1927–1946 | [10.1016/j.jfranklin.2011.05.012](https://doi.org/10.1016/j.jfranklin.2011.05.012) | Yapay arı kolonisi (ABC) algoritmasıyla AVR'nin PID ayarı; parametre değişimine karşı dayanıklılık analizi | ABC ile ayarlanan AVR'nin performansı başka yöntemlerle karşılaştırılıyor ve parametre değişimine karşı dayanıklılığı inceleniyor (Gazi Üniv.). **Hangi yöntemlerle karşılaştırıldığını makaleden okuyun** | |
| 5 | V. Mukherjee, S. P. Ghoshal, 2007 | Intelligent particle swarm optimized fuzzy PID controller for AVR system | Electric Power Systems Research, 1689–1698 | [10.1016/j.epsr.2006.12.004](https://doi.org/10.1016/j.epsr.2006.12.004) | "Çılgınlık tabanlı" PSO (CRPSO) ile PID kazançları bulunuyor, bulanık mantıkla çalışma anında ayarlanıyor; GA ile karşılaştırma | CRPSO ile bulunan kazançlar, ikili kodlu GA'ya göre daha iyi sonuç veriyor | |
| 6 | S. Panda, B. K. Sahu, P. K. Mohanty, 2012 | Design and performance analysis of PID controller for an automatic voltage regulator system using simplified particle swarm optimization | J. Franklin Institute 349(8), 2609–2625 | [10.1016/j.jfranklin.2012.06.008](https://doi.org/10.1016/j.jfranklin.2012.06.008) | Basitleştirilmiş PSO (Many Optimizing Liaisons, MOL); basamak cevabı, kök yer ve Bode analizi | MOL ile ayarlanan PID, ABC ve standart PSO'dan daha iyi performans gösteriyor | |
| 7 | D. H. Kim, 2011 | Hybrid GA–BF based intelligent PID controller tuning for AVR system | Applied Soft Computing 11(1), 11–22 | [10.1016/j.asoc.2009.01.004](https://doi.org/10.1016/j.asoc.2009.01.004) | Genetik algoritma ile bakteri yiyecek arama (BF) algoritmasının karışımı | Karma GA–BF yöntemi, GA, PSO ve GA-PSO'dan daha etkili PID kazançları buluyor (bu cümle başka bir makalenin özetinden; kontrol edin) | |
| 8 | D. Devaraj, B. Selvabala, 2009 | Real-coded genetic algorithm and fuzzy logic approach for real-time tuning of proportional–integral–derivative controller in automatic voltage regulator system | IET Gener. Transm. Distrib. 3(7), 641–649 | [10.1049/iet-gtd.2008.0287](https://doi.org/10.1049/iet-gtd.2008.0287) | Gerçel kodlu GA ile en iyi PID kazançları; bulanık mantıkla çalışma anında ayar | AVR simülasyonlarında iyi geçici cevap veren PID elde ediliyor | |
| 9 | S. Ekinci, B. Hekimoğlu, 2019 | Improved kidney-inspired algorithm approach for tuning of PID controller in AVR system | IEEE Access 7, 39935–39947 | [10.1109/ACCESS.2019.2906980](https://doi.org/10.1109/ACCESS.2019.2906980) | Geliştirilmiş böbrek esinli algoritma (IKA) ve yeni amaç fonksiyonu; kutup-sıfır, Bode ve dayanıklılık analizi | Aşım, oturma, yükselme ve tepe süresi küçülüyor, kalıcı hata sıfırlanıyor; diğer yöntemlerden daha iyi (Batman Üniv.) | |
| 10 | Z. Bingul, O. Karahan, 2018 | A novel performance criterion approach to optimum design of PID controller using cuckoo search algorithm for AVR system | J. Franklin Institute 355(13), 5534–5559 | [10.1016/j.jfranklin.2018.05.056](https://doi.org/10.1016/j.jfranklin.2018.05.056) | Guguk kuşu arama (cuckoo search) algoritması ve yeni bir performans ölçütü ile PID ayarı | Yeni ölçütle ayarlanan PID'nin AVR cevabı diğer ölçütlerle karşılaştırılıyor (Kocaeli Üniv.). **Ölçütün ayrıntısını makaleden okuyun** | |
| 11 | E. Çelik, R. Durgut, 2018 | Performance enhancement of automatic voltage regulator by modified cost function and symbiotic organisms search algorithm | Eng. Science and Technology, an Int. J. 21(5), 1104–1111 | [10.1016/j.jestch.2018.08.006](https://doi.org/10.1016/j.jestch.2018.08.006) | Simbiyotik organizmalar arama (SOS) algoritması; zaman ve frekans bölgesini birlikte ölçen yeni maliyet fonksiyonu | Önceki çalışmalardan daha iyi kontrol performansı; parametre belirsizliği ve dış bozucuya karşı dayanıklı (Düzce ve Karabük Üniv.) | |
| 12 | M. J. Blondin, J. Sanchis, P. Sicard, J. M. Herrero, 2018 | New optimal controller tuning method for an AVR system using a simplified Ant Colony Optimization with a new constrained Nelder–Mead algorithm | Applied Soft Computing 62, 216–229 | [10.1016/j.asoc.2017.10.007](https://doi.org/10.1016/j.asoc.2017.10.007) | Basitleştirilmiş karınca kolonisi + kısıtlı Nelder–Mead; doyma, gürültülü ölçüm ve 2 serbestlik dereceli PID de inceleniyor | Yöntem AVR parametre değişimlerine, kontrol sinyali doymasına ve ölçüm gürültüsüne karşı da kullanılabiliyor | |
| 13 | A. M. Mosaad, M. A. Attia, A. Y. Abdelaziz, 2019 | Whale optimization algorithm to tune PID and PIDA controllers on AVR system | Ain Shams Engineering Journal 10(4), 755–767 | [10.1016/j.asej.2019.07.004](https://doi.org/10.1016/j.asej.2019.07.004) | Balina optimizasyon algoritması (WOA) ile PID ve PIDA (ivme terimli PID) ayarı | PIDA, PID'den daha iyi; en iyi sonuç WOA + PIDA | |
| 14 | M. Micev, M. Ćalasan, Z. M. Ali, H. M. Hasanien, S. H. E. Abdel Aleem, 2021 | Optimal design of automatic voltage regulation controller using hybrid simulated annealing – Manta ray foraging optimization algorithms | Ain Shams Engineering Journal 12(1), 641–657 | [10.1016/j.asej.2020.07.010](https://doi.org/10.1016/j.asej.2020.07.010) | Manta vatozu yiyecek arama + benzetilmiş tavlama karması; 4 farklı PID türü ve yeni amaç fonksiyonları | Karma yöntemle ayarlanan kontrolcüler diğer algoritmalardan iyi, özellikle yakınsama hızı artıyor; bozucu bastırma inceleniyor | |
| 15 | M. A. Sahib, 2015 | A novel optimal PID plus second order derivative controller for AVR system | Eng. Science and Technology, an Int. J. 18(2) | [10.1016/j.jestch.2014.11.006](https://doi.org/10.1016/j.jestch.2014.11.006) | PID'ye ikinci türev terimi eklenmiş PIDD² kontrolcü, optimizasyonla ayarlanıyor | PIDD², PID ve kesirli dereceli PID'den (FOPID) daha iyi cevap veriyor | |

## B. AVR'de kesirli dereceli ve gelişmiş kontrolcüler

| # | Yazar(lar), yıl | Başlık | Dergi | DOI / link | Yöntem | Sonuç (özetten) | Kontrol |
|---|---|---|---|---|---|---|---|
| 16 | M. Zamani, M. Karimi-Ghartemani, N. Sadati, M. Parniani, 2009 | Design of a fractional order PID controller for an AVR using particle swarm optimization | Control Engineering Practice 17(12), 1380–1387 | [10.1016/j.conengprac.2009.07.005](https://doi.org/10.1016/j.conengprac.2009.07.005) | Kesirli dereceli PID (FOPID, 5 parametre) PSO ile tasarlanıyor | FOPID, model belirsizliklerine karşı dayanıklılığı çok artırıyor | |
| 17 | Y. Tang, M. Cui, C. Hua, L. Li, Y. Yang, 2012 | Optimum design of fractional order PIλDμ controller for AVR system using chaotic ant swarm | Expert Systems with Applications | [10.1016/j.eswa.2012.01.007](https://doi.org/10.1016/j.eswa.2012.01.007) | Kaotik karınca sürüsü (CAS) ile FOPID; amaç fonksiyonu aşım, kalıcı hata, yükselme ve oturma süresinden oluşuyor | CAS-FOPID iyi referans takibi sağlıyor ve dayanıklılığı artırıyor. **Cilt/sayfa makaleden alınacak** | |
| 18 | I. Pan, S. Das, 2013 | Frequency domain design of fractional order PID controller for AVR system using chaotic multi-objective optimization | Int. J. Electrical Power & Energy Systems 51, 106–118 | [10.1016/j.ijepes.2013.02.021](https://doi.org/10.1016/j.ijepes.2013.02.021) | Henon kaotik haritasıyla güçlendirilmiş NSGA-II, frekans bölgesinde çok amaçlı FOPID tasarımı (faz payı ile hız arasındaki ödünleşim) | Henon'lu sürüm, orijinal NSGA-II'den iyi; frekans bölgesinde tasarım kararlılığı ve dayanıklılığı garanti ediyor | |
| 19 | A. Sikander, P. Thakur, R. C. Bansal, S. Rajasekar, 2018 | A novel technique to design cuckoo search based FOPID controller for AVR in power systems | Computers & Electrical Engineering 70 (sayfa aralığını makaleden alın) | [10.1016/j.compeleceng.2017.07.005](https://doi.org/10.1016/j.compeleceng.2017.07.005) | Guguk kuşu arama algoritmasıyla FOPID kazançları ve kesirli dereceleri | Diğer yöntemlere göre daha iyi zaman cevabı | |
| 20 | M. E. Ortiz-Quisbert, M. A. Duarte-Mermoud, F. Milla, R. Castro-Linares, G. Lefranc, 2018 | Optimal fractional order adaptive controllers for AVR applications | Electrical Engineering 100(1), 267–283 | [10.1007/s00202-016-0502-2](https://doi.org/10.1007/s00202-016-0502-2) | Kesirli dereceli model referanslı uyarlamalı kontrol (FOMRAC) ve FOPID; SQP, PSO ve GA ile ayar | PSO ile optimize edilen kesirli kontrolcüler, PID'ye göre belirsizliğe daha dayanıklı ve daha hızlı | |
| 21 | A. Dòria-Cerezo, V. I. Utkin, R. S. Muñoz-Aguilar, E. Fossas, 2012 | Control of a stand-alone wound rotor synchronous generator: two sliding mode approaches via regulation of the d-voltage component | IEEE Trans. Control Systems Technology 20(3), 779–786 | [10.1109/TCST.2011.2142310](https://doi.org/10.1109/TCST.2011.2142310) | Şebekeden bağımsız, sargılı rotorlu senkron generatörde stator geriliminin kayan kipli (sliding mode) kontrolü; biri PI dış döngülü, biri integral durumlu iki yaklaşım | İki kontrolcü de simülasyon ve deneyle doğrulanıyor. **Bizim sistemimize çok yakın: ada modunda, uyartımla gerilim kontrolü** | |

## C. Rüzgâr türbininde gerilim kontrolü ve generatörler

| # | Yazar(lar), yıl | Başlık | Dergi | DOI / link | Yöntem | Sonuç (özetten) | Kontrol |
|---|---|---|---|---|---|---|---|
| 22 | T.-L. Chern, P.-L. Pan, Y.-H. Chern, J.-X. Huang, J.-H. Chou, W.-M. Lin, C.-C. Cheng, 2014 | Stand-alone excitation synchronous wind power generators with power flow management strategy | The Journal of Engineering (IET) 2014(9), 522–530 | [10.1049/joe.2014.0217](https://doi.org/10.1049/joe.2014.0217) | Şebekeden bağımsız uyartımlı senkron rüzgâr generatörü; AVR uyartım akımını ayarlıyor, servo motor ve batarya ile güç akışı yönetimi | Laboratuvar prototipiyle gerilim ve frekans sabit tutuluyor. **Konumuza en yakın makale: rüzgâr + uyartımlı senkron generatör + AVR** | |
| 23 | C. N. Bhende, S. Mishra, S. G. Malla, 2011 | Permanent magnet synchronous generator-based standalone wind energy supply system | IEEE Trans. Sustainable Energy 2(4), 361– | [10.1109/TSTE.2011.2159253](https://doi.org/10.1109/TSTE.2011.2159253) | Ada modunda PMSG'li rüzgâr sistemi; batarya, yakıt hücresi ve elektrolizörü DC bara gerilimine göre yöneten algoritma | DC bara gerilimi ve AC yük gerilimi sabit ve dengeli tutuluyor | |
| 24 | M. E. Haque, M. Negnevitsky, K. M. Muttaqi, 2010 | A novel control strategy for a variable-speed wind turbine with a permanent-magnet synchronous generator | IEEE Trans. Industry Applications 46(1), 331–339 | [UoW arşiv kaydı](https://ro.uow.edu.au/infopapers/3407) (DOI'yi IEEE Xplore'dan alın) | Ada modunda PMSG; generatör tarafı dönüştürücü en büyük gücü çekiyor, yük tarafı gerilim ve frekansı ayarlıyor, fazla güç yük direncinde harcanıyor; küçük sinyal analizi | Değişken rüzgâr ve yükte gerilim ve frekans ayarlanabiliyor | |
| 25 | M. Chinchilla, S. Arnaltes, J. C. Burgos, 2006 | Control of permanent-magnet generators applied to variable-speed wind-energy systems connected to the grid | IEEE Trans. Energy Conversion 21(1), 130–135 | [10.1109/TEC.2005.853735](https://doi.org/10.1109/TEC.2005.853735) | PMSG + PWM doğrultucu + DC bara + PWM evirici; şebeke tarafında vektör kontrol | 3 kW prototipte en büyük güç çekme ve güç faktörü ayarı deneyle gösteriliyor | |
| 26 | R. Pena, J. C. Clare, G. M. Asher, 1996 | Doubly fed induction generator using back-to-back PWM converters and its application to variable-speed wind-energy generation | IEE Proc. Electric Power Applications 143(3), 231–241 | [10.1049/ip-epa:19960288](https://doi.org/10.1049/ip-epa:19960288) | Çift beslemeli asenkron generatör (DFIG), rotor devresinde sırt sırta PWM dönüştürücüler, vektör kontrol | 7,5 kW deney düzeneğinde en büyük enerji için hız takibi başarılı | |
| 27 | S. Müller, M. Deicke, R. W. De Doncker, 2002 | Doubly fed induction generator systems for wind turbines | IEEE Industry Applications Magazine 8(3), 26–33 | [10.1109/2943.999610](https://doi.org/10.1109/2943.999610) | 1,5 MW üstü türbinler için DFIG sisteminin tanıtımı | DFIG, büyük güçlerde değişken hızlı türbini ucuza yapmayı sağlıyor | |
| 28 | Z. Chen, J. M. Guerrero, F. Blaabjerg, 2009 | A review of the state of the art of power electronics for wind turbines | IEEE Trans. Power Electronics 24(8), 1859–1875 | [10.1109/TPEL.2009.2017082](https://doi.org/10.1109/TPEL.2009.2017082) | Derleme: rüzgâr türbini generatörleri, dönüştürücü topolojileri, şebeke bağlantısı | Türbin ve rüzgâr çiftliği topolojileri ile dönüştürücülerin kullanım yerleri özetleniyor | |

## D. PID'nin temelleri

| # | Yazar(lar), yıl | Başlık | Dergi | DOI / link | Yöntem | Sonuç (özetten) | Kontrol |
|---|---|---|---|---|---|---|---|
| 29 | J. G. Ziegler, N. B. Nichols, 1942 | Optimum settings for automatic controllers | Transactions of the ASME 64, 759–768 | [ASME izniyle yayımlanmış kopya](https://elec3004.uqcloud.net/2015/assignments/PS4-Z_N_Original.pdf) (DOI doğrulanmadı) | Deneysel PID ayar kuralları (Ziegler–Nichols yöntemi) | Bugün hâlâ kullanılan klasik PID ayar kuralları | |
| 30 | K. J. Åström, T. Hägglund, 2001 | The future of PID control | Control Engineering Practice 9(11), 1163–1175 | [10.1016/S0967-0661(01)00062-4](https://doi.org/10.1016/S0967-0661(01)00062-4) | Derleme: PID'de tasarım şartları, kararlılık, tasarım, uygulama | PID'nin durumu ve geleceği, alternatifleri tartışılıyor | |
| 31 | K. H. Ang, G. Chong, Y. Li, 2005 | PID control system analysis, design, and technology | IEEE Trans. Control Systems Technology 13(4), 559–576 | [10.1109/TCST.2005.847331](https://doi.org/10.1109/TCST.2005.847331) | Derleme: PID yazılımları, donanım modülleri, patentli ayar kuralları | Otomatik ayar araçları elle ayar yükünü azaltıyor | |

---

## Bizim çalışmamızla ilişkisi (rapordaki literatür özetine dayanak)

- [3]–[15] ve [16]–[20] bizimle aynı tip **AVR modelini** (yükselteç, uyartıcı, generatör, sensör; her biri 1. dereceden) kullanıyor. Bizim farkımız: rüzgârı modele **bozucu** olarak eklememiz ve PID'yi elle (kök yer + simülasyon) ayarlamamız. Bu makalelerin çoğu kazançları **optimizasyon algoritmalarıyla** buluyor. **Kontrol edin:** bu makalelerdeki model değerleri bizimkiyle aynı mı? (Birçoğu yükselteç 10/(0,1s+1), uyartıcı 1/(0,4s+1), generatör 1/(s+1) kullanıyor olabilir, sensörün zaman sabiti farklı olabilir. Claude bunu makaleleri açarak doğrulamadı.)
- [21], [22] **şebekeden bağımsız** (ada modunda) generatörde **uyartımla gerilim kontrolü** yapıyor; sistem tanımımıza en yakın olanlar.
- [23], [24] ada modundaki rüzgâr sisteminde gerilimi **güç elektroniğiyle** (PMSG + dönüştürücü) tutuyor. Bu, bizim modelimizin dışında kalan diğer yol. Raporda "sınırlar" kısmında anılabilir.
- [25]–[28] rüzgâr türbini generatör tiplerini (PMSG, DFIG) ve dönüştürücüleri anlatıyor: giriş bölümü için.
- [29]–[31] PID'nin kendisi: kontrolcü tasarımı bölümü için.

## Doğrulama notları (Claude, 2026-12-20)

- Her satır için bir web araması yapıldı; DOI, dergi, cilt ve sayfa bilgisi yayıncı veya kütüphane kayıtlarından alındı.
- Boş kalan veya "makaleden alınacak" diye yazılan yerler (ör. [17]'in cilt/sayfası, [15], [19] ve [23]'in sayfa aralığı, [24]'nin DOI'si, [29]'nin DOI'si) aramada kesin bulunamadı. Makaleyi açınca doldurun.
- [3] Gaing'in tam metnine Claude ulaşamadı; model değerlerinin bizimkiyle aynı olduğu iddiası raporda **yazılmadı**.
- Ders kitabı (H. Saadat, *Power System Analysis*): model değerlerimizin kaynağı. Claude, kitaptaki AVR örneğinin bu değerleri kullandığını aramayla doğrulayamadı. **Kitabın "Power System Control" bölümündeki AVR örneğine bakın.**

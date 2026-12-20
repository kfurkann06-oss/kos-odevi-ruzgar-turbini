function kontrol()
% KONTROL  Kodun dogru calistigini tek komutla test eder.
%
% Calistirma: bu klasorde komut penceresine  kontrol  yazin.
% Her satirda hesaplanan deger, beklenen deger ve GECTI / KALDI yazar.
% Beklenen degerler rapordaki ve HTML dosyasindaki sayilardir.
% Hepsi GECTI ise analiz.m ve arayuz.m'deki hesaplar dogru demektir.
% KALDI cikarsa: ekran goruntusunu ve 'version' ciktisini gonderin.

p = model_parametreleri();
fprintf('MATLAB surumu: %s\n\n', version);
n = 0; hata = 0;

% 1) Acik cevrim paydasi
D = conv(conv([p.tA 1], [p.tE 1]), conv([p.tG 1], [p.tR 1]));
test('Payda katsayisi s^3', D(2), 0.067, 1e-9);
test('Payda katsayisi s^2', D(3), 0.615, 1e-9);
test('Payda katsayisi s^1', D(4), 1.55, 1e-9);

% 2) Routh siniri
a4 = D(1); a3 = D(2); a2 = D(3); a1 = D(4);
b1 = (a3*a2 - a4*a1) / a3;  a0max = b1*a1/a3;
test('Routh KA siniri', a0max - 1, 12.157, 0.005);
test('Sinirda frekans w (rad/s)', sqrt(a0max/b1), 4.810, 0.005);
rk = kutuplar(p, 'P', a0max - 1);
test('Sinirda en sagdaki kutbun gercel kismi', max(real(rk)), 0, 1e-4);

% 3) Sadece P
[t, V] = simule(p, struct('mod', 'P', 'KA', 10, 'T', 40));
m = olcum(t, V, 10/11);
test('P, KA=10: 40 s sonundaki gerilim (pu)', m.son, 0.909, 0.002);
test('P, KA=10: asim (%)', m.asim, 82.7, 0.2);
test('P, KA=10: oturma (s)', m.ts, 19.08, 0.05);

% 4) PID
rp = kutuplar(p, 'PID', p.KA, p.Kp, p.Ki, p.Kd);
test('PID: en sagdaki kutup', max(real(rp)), -0.251, 0.005);
test('PID: kararli mi (1=evet)', double(all(real(rp) < 0)), 1, 0);
rpd = kutuplar(p, 'PID', p.KA, p.Kp, 0, p.Kd);
test('PD (Ki=0): kararli mi (1=evet)', double(all(real(rpd) < 0)), 1, 0);
[t, V] = simule(p, struct('mod', 'PID', 'T', 20));
m = olcum(t, V, 1);
test('PID: kalici gerilim (pu)', m.son, 1.000, 0.001);
test('PID: asim (%)', m.asim, 0.60, 0.05);
test('PID: oturma (s)', m.ts, 1.25, 0.02);

% 5) Ruzgar testi
r = ruzgar_testi(p, struct('mod', 'yok'));
test('Kontrolsuz: 10 s sonra sapma (%)', r.sapma, 5.96, 0.02);
r = ruzgar_testi(p, struct('mod', 'P', 'KA', 10));
test('P: ruzgar sapmasi (%)', r.sapma, 0.90, 0.02);
r = ruzgar_testi(p, struct('mod', 'PID'));
test('PID: ruzgar sapmasi (%)', r.sapma, 0.54, 0.02);
test('PID: toparlanma (s)', r.toparlanma, 0.39, 0.02);

% 6) Parametre analizinden iki ornek
pp = p; pp.tE = 0.8;
[t, V] = simule(pp, struct('mod', 'PID', 'T', 40));
m = olcum(t, V, 1);
test('tauE = 0.8: asim (%)', m.asim, 10.65, 0.1);
[t, V] = simule(p, struct('mod', 'PID', 'Kd', 0.1, 'T', 40));
m = olcum(t, V, 1);
test('Kd = 0.1: asim (%)', m.asim, 40.17, 0.2);

fprintf('\n%d testten %d tanesi GECTI', n, n - hata);
if hata == 0
    fprintf(' -> HEPSI TAMAM.\n');
else
    fprintf(' -> %d tanesi KALDI, ekran goruntusunu gonderin.\n', hata);
end

    function test(ad, deger, beklenen, tol)
        n = n + 1;
        if abs(deger - beklenen) <= tol + 1e-12
            durum = 'GECTI';
        else
            durum = 'KALDI'; hata = hata + 1;
        end
        fprintf('%-42s %10.4f   beklenen %10.4f   %s\n', ad, deger, beklenen, durum);
    end
end

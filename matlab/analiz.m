%% ANALIZ.M  Ruzgar turbini gerilim kontrolu - butun analizler (Kisim 4-5)
%
% Calistirma: MATLAB'da bu klasore gecin (Current Folder) ve komut
% penceresine  analiz  yazin. Sonuclar komut penceresine yazilir,
% grafikler "grafikler" klasorune PNG olarak kaydedilir.
%
% Toolbox GEREKMEZ: simulasyon expm ile, kutuplar roots ile hesaplanir.
% Control System Toolbox varsa en sonda ayni sonuclar tf/step/stepinfo/
% rlocus/margin ile ikinci kez hesaplanip karsilastirilir.
%
% Bolumler:
%   1) Parametreler ve acik cevrim
%   2) Sadece P: kalici hata tablosu
%   3) Routh: KA siniri (12.16 kontrolu)
%   4) Kok yer egrisi
%   5) Sadece P basamak cevabi (KA = 2 ve 10)
%   6) PID: kutuplar ve basamak cevabi
%   7) Ruzgar testi: 10 -> 12 m/s
%   8) Parametre analizi (tauG, tauE, KA, Kd, Ki, dv) - raporda Tablo 6.3
%   9) Hedefler tuttu mu?
%  10) (varsa) Control System Toolbox ile capraz kontrol

clear; clc; close all;
p = model_parametreleri();
klasor = fullfile(fileparts(mfilename('fullpath')), 'grafikler');
if ~exist(klasor, 'dir'), mkdir(klasor); end
kaydet = @(f, ad) print(f, fullfile(klasor, ad), '-dpng', '-r150');

fprintf('==============================================================\n');
fprintf(' Ruzgar turbini gerilim kontrolu (AVR) - analiz\n');
fprintf('==============================================================\n\n');

%% 1) Parametreler ve acik cevrim -----------------------------------------
fprintf('1) PARAMETRELER\n');
fprintf('   Yukseltec  KA/(%.2fs+1)   KA tasarlanacak\n', p.tA);
fprintf('   Uyartici   %g/(%.2fs+1)\n', p.KE, p.tE);
fprintf('   Generator  %g/(%.2fs+1)\n', p.KG, p.tG);
fprintf('   Sensor     %g/(%.2fs+1)\n', p.KR, p.tR);
fprintf('   Ruzgar     %.2f/(%.1fs+1)  (bizim kabulumuz)\n\n', p.Kv, p.tm);

D = conv(conv([p.tA 1], [p.tE 1]), conv([p.tG 1], [p.tR 1]));
fprintf('   Acik cevrim paydasi D(s) = %.3f s^4 + %.3f s^3 + %.3f s^2 + %.3f s + %.0f\n', D);
fprintf('   Acik cevrim kutuplari: %s\n\n', mat2str(sort(roots(D))', 4));

%% 2) Sadece P: kalici hata tablosu ---------------------------------------
fprintf('2) SADECE P: KALICI HATA TABLOSU\n');
fprintf('   %4s | %-17s | %-11s | %-7s | %-10s\n', 'KA', 'Kalici gerilim', 'Kalici hata', 'Asim', 'Oturma(%2)');
fprintf('   -----+-------------------+-------------+---------+-----------\n');
for KA = [1 2 5 10]
    Vson = KA / (1 + KA);                          % formul: KA/(1+KA)
    [t, V] = simule(p, struct('mod', 'P', 'KA', KA, 'T', 40));
    m = olcum(t, V, Vson);
    fprintf('   %4g | %5.3f pu (%3.0f V) | %9.1f %% | %5.1f %% | %7.2f s\n', ...
        KA, Vson, Vson*p.Vbaz, 100/(1+KA), m.asim, m.ts);
end
fprintf('   Formul: kalici hata = 1/(1+KA). KA buyudukce hata azaliyor ama asim artiyor.\n\n');

%% 3) Routh ---------------------------------------------------------------
fprintf('3) ROUTH KARARLILIK ANALIZI (sadece P)\n');
% Karakteristik denklem: a4 s^4 + a3 s^3 + a2 s^2 + a1 s + (1 + KA) = 0
a4 = D(1); a3 = D(2); a2 = D(3); a1 = D(4); a0sabit = D(5);
b1 = (a3*a2 - a4*a1) / a3;               % s^2 satirinin ilk elemani
a0max = b1 * a1 / a3;                    % c1 > 0 sarti: a0 < b1*a1/a3
KAkrit = (a0max - a0sabit) / (p.KE*p.KG*p.KR);
wkrit = sqrt(a0max / b1);                % yardimci polinom b1 s^2 + a0 = 0
% 500 ile carpilmis hali (elle cozumdeki sayilar):
fprintf('   500 ile carpilmis denklem: s^4 + %.1f s^3 + %.1f s^2 + %.0f s + 500(1+KA) = 0\n', 500*a3, 500*a2, 500*a1);
fprintf('   s^2 satiri ilk eleman b1 = %.2f (500 ile carpilmis olcekte)\n', 500*b1);
fprintf('   c1 > 0  =>  1 + KA < %.3f  =>  KA < %.2f\n', a0max, KAkrit);
fprintf('   Sinirda salinim frekansi: s = +-j%.2f rad/s\n', wkrit);
rk = kutuplar(p, 'P', KAkrit);
[~, i] = max(real(rk));
fprintf('   Kontrol: KA = %.3f icin roots() en sagdaki kok = %.4f %+.4fj\n', KAkrit, real(rk(i)), abs(imag(rk(i))));
if abs(KAkrit - 12.16) < 0.01 && abs(wkrit - 4.81) < 0.01
    fprintf('   >> 12.16 ve 4.81 elle yapilan Routh hesabiyla AYNI.\n\n');
else
    fprintf('   >> DIKKAT: elle hesapla (12.16, 4.81) farkli cikti!\n\n');
end

%% 4) Kok yer egrisi ------------------------------------------------------
Kler = 0:0.01:25;
KK = zeros(4, numel(Kler));
for j = 1:numel(Kler)
    KK(:, j) = kutuplar(p, 'P', Kler(j));
end
f1 = figure('Name', 'Kok yer', 'Color', 'w', 'Position', [80 80 760 520]);
plot(real(KK(:)), imag(KK(:)), '.', 'Color', [0.12 0.37 0.60], 'MarkerSize', 4); hold on;
pa = roots(D);
plot(real(pa), imag(pa), 'rx', 'MarkerSize', 12, 'LineWidth', 2);
plot([0 0], wkrit*[1 -1], 'o', 'MarkerFaceColor', [0.18 0.62 0.35], 'MarkerEdgeColor', 'none');
r10 = kutuplar(p, 'P', 10);
plot(real(r10), imag(r10), 's', 'MarkerFaceColor', [0.76 0.48 0], 'MarkerEdgeColor', 'none');
plot([0 0], [-9 9], 'k-');
plot([-23 5], [0 0], 'k-');
text(0.3, wkrit + 0.6, sprintf('j%.2f (KA = %.2f)', wkrit, KAkrit), 'Color', [0.18 0.62 0.35]);
[~, iBaskin] = max(real(r10));             % baskin (sanal eksene en yakin) kutup
text(real(r10(iBaskin)) - 4, abs(imag(r10(iBaskin))) + 0.6, 'KA = 10', 'Color', [0.76 0.48 0]);
grid on; axis([-23 5 -9 9]);
xlabel('Gercel eksen \sigma'); ylabel('Sanal eksen j\omega');
title('Kok yer egrisi: KA 0''dan 25''e (sadece P)');
legend({'kapali cevrim kutuplari', 'acik cevrim kutbu (KA = 0)', 'sanal ekseni kesme', 'KA = 10'}, 'Location', 'southwest');
kaydet(f1, '1_kok_yer.png');
fprintf('4) KOK YER: KA = 10 icin kutuplar: %s\n', mat2str(r10.', 3));
fprintf('   Grafik: grafikler/1_kok_yer.png\n\n');

%% 5) Sadece P basamak cevabi --------------------------------------------
fprintf('5) SADECE P BASAMAK CEVABI\n');
[t2, V2]   = simule(p, struct('mod', 'P', 'KA', 2,  'T', 20));
[t10, V10] = simule(p, struct('mod', 'P', 'KA', 10, 'T', 20));
f2 = figure('Name', 'Sadece P', 'Color', 'w', 'Position', [100 100 760 440]);
plot(t2, V2, 'Color', [0.18 0.62 0.35], 'LineWidth', 2); hold on;
plot(t10, V10, 'Color', [0.77 0.24 0.24], 'LineWidth', 2);
plot([0 20], [1 1], '--', 'Color', [0.18 0.62 0.35]);
grid on; ylim([0 1.8]);
xlabel('zaman t (s)'); ylabel('cikis gerilimi V_t (pu), 1 pu = 400 V');
title('Sadece P kontrolcu: generator calistirildiginda gerilim');
legend({'KA = 2', 'KA = 10', 'hedef 1 pu'}, 'Location', 'northeast');
kaydet(f2, '2_sadece_P.png');
fprintf('   KA = 10: tepe %.3f pu (%.0f V), son deger %.3f pu (%.0f V)\n', ...
    max(V10), max(V10)*p.Vbaz, 10/11, 10/11*p.Vbaz);
fprintf('   Grafik: grafikler/2_sadece_P.png\n\n');

%% 6) PID -----------------------------------------------------------------
fprintf('6) PID (Kp = %g, Ki = %g, Kd = %g, KA = %g)\n', p.Kp, p.Ki, p.Kd, p.KA);
rp = kutuplar(p, 'PID', p.KA, p.Kp, p.Ki, p.Kd);
fprintf('   Kapali cevrim kutuplari:\n');
for j = 1:numel(rp)
    fprintf('      %8.3f %+8.3fj\n', real(rp(j)), imag(rp(j)));
end
fprintf('   PID sifirlari (Kd s^2 + Kp s + Ki = 0): %s\n', mat2str(roots([p.Kd p.Kp p.Ki]).', 3));
if all(real(rp) < 0), fprintf('   >> Butun kutuplar solda: sistem KARARLI.\n'); end

[tp, Vp] = simule(p, struct('mod', 'PID', 'T', 20));
mPID = olcum(tp, Vp, 1);
[t10b, V10b] = simule(p, struct('mod', 'P', 'KA', 10, 'T', 40));
mP = olcum(t10b, V10b, 10/11);   % oturma icin daha uzun sure
fprintf('\n   %-20s | %-16s | %-16s\n', 'Olcu', 'Sadece P (KA=10)', 'PID');
fprintf('   ---------------------+------------------+-----------------\n');
fprintf('   %-20s | %7.3f pu       | %7.3f pu\n', 'Kalici gerilim', mP.son, mPID.son);
fprintf('   %-20s | %7.3f pu       | %7.3f pu\n', 'En yuksek deger', mP.tepe, mPID.tepe);
fprintf('   %-20s | %7.1f %%        | %7.2f %%\n', 'Asim', mP.asim, mPID.asim);
fprintf('   %-20s | %7.2f s        | %7.2f s\n', 'Oturma suresi (%2)', mP.ts, mPID.ts);
fprintf('   %-20s | %7.1f %%        | %7.2f %%\n\n', 'Kalici hata', (1 - mP.son)*100, abs(1 - mPID.son)*100);

f3 = figure('Name', 'P ve PID', 'Color', 'w', 'Position', [120 120 760 440]);
i6 = tp <= 6;
plot(t10(t10 <= 6), V10(t10 <= 6), 'Color', [0.77 0.24 0.24], 'LineWidth', 1.5); hold on;
plot(tp(i6), Vp(i6), 'Color', [0.12 0.37 0.60], 'LineWidth', 2.5);
plot([0 6], [1 1], '--', 'Color', [0.18 0.62 0.35]);
plot([0 6], [1.1 1.1], ':', 'Color', [0.88 0.66 0]);
grid on; ylim([0 1.8]);
xlabel('zaman t (s)'); ylabel('cikis gerilimi V_t (pu)');
title('Calistirma aninda gerilim: sadece P ve PID');
legend({'sadece P (KA = 10)', 'PID', 'hedef 1 pu = 400 V', '+%10 siniri'}, 'Location', 'northeast');
kaydet(f3, '3_P_ve_PID.png');
fprintf('   Grafik: grafikler/3_P_ve_PID.png\n\n');

%% 7) Ruzgar testi --------------------------------------------------------
fprintf('7) RUZGAR TESTI: gerilim oturmusken ruzgar 10 -> 12 m/s (dv = %g m/s)\n', p.dv);
rY   = ruzgar_testi(p, struct('mod', 'yok'));
rP   = ruzgar_testi(p, struct('mod', 'P', 'KA', 10));
rPID = ruzgar_testi(p, struct('mod', 'PID'));
fprintf('   %-18s | %-14s | %-26s\n', 'Durum', 'En buyuk sapma', 'Sonunda');
fprintf('   -------------------+----------------+----------------------------\n');
fprintf('   %-18s | +%5.2f %% (%+4.1f V) | %.3f pu, duzelmiyor\n', 'Kontrolcu yok', rY.sapma, rY.sapma/100*p.Vbaz, rY.V(end));
fprintf('   %-18s | +%5.2f %%        | %.3f pu (oncesi %.3f)\n', 'Sadece P (KA=10)', rP.sapma, rP.V(end), rP.taban);
fprintf('   %-18s | +%5.2f %% (%+4.1f V) | %.2f s''de +-%%0.5 icine, %.3f pu\n\n', 'PID', ...
    rPID.sapma, rPID.sapma/100*p.Vbaz, rPID.toparlanma, rPID.V(end));

f4 = figure('Name', 'Ruzgar', 'Color', 'w', 'Position', [140 140 760 440]);
plot(rY.t, rY.V, '--', 'Color', [0.6 0.6 0.6], 'LineWidth', 1.5); hold on;
plot(rP.t, rP.V - rP.taban + 1, 'Color', [0.77 0.24 0.24], 'LineWidth', 1.5);
plot(rPID.t, rPID.V, 'Color', [0.12 0.37 0.60], 'LineWidth', 2.5);
plot([0 8], [1.02 1.02], ':', 'Color', [0.88 0.66 0]);
grid on; xlim([0 8]); ylim([0.99 1.07]);
xlabel('ruzgar arttiktan sonra gecen zaman (s)'); ylabel('cikis gerilimi V_t (pu)');
title('Ruzgar 10 -> 12 m/s ani artis');
legend({'kontrolcu yok', 'sadece P (0.909 pu, 1''e kaydirildi)', 'PID', '+%2 siniri'}, 'Location', 'northeast');
kaydet(f4, '4_ruzgar.png');
fprintf('   Grafik: grafikler/4_ruzgar.png\n\n');

%% 8) Parametre analizi (raporda Tablo 6.3) ------------------------------
% Her seferinde tek parametre degistirilir, digerleri nominal degerde kalir.
fprintf('8) PARAMETRE ANALIZI (PID; nominal: tauG = 1, tauE = 0.4, KA = 10, Kd = 0.28, Ki = 0.25, dv = 2)\n');
fprintf('   %-16s %6s | %8s | %10s | %13s | %s\n', 'Parametre', 'Deger', 'Asim', 'Oturma(%2)', 'Ruzgar sapma', 'Toparlanma (+-%0.5)');
fprintf('   -----------------------------------------------------------------------------------------\n');
liste = { 'Generator tauG', 'tG', [0.5 1 2];
          'Uyartici tauE',  'tE', [0.2 0.4 0.8];
          'Yukseltec KA',   'KA', [5 10 15];
          'Turev Kd',       'Kd', [0.1 0.28 0.5];
          'Integral Ki',    'Ki', [0 0.25 0.6];
          'Ruzgar dv',      'dv', [1 2 4] };
f5 = figure('Name', 'Parametre analizi', 'Color', 'w', 'Position', [160 60 980 680]);
renk = [0.88 0.66 0; 0.12 0.37 0.60; 0.77 0.24 0.24];
alt = 0;
for i = 1:size(liste, 1)
    alan = liste{i, 2};
    if any(strcmp(alan, {'tG', 'tE', 'Kd', 'Ki'})), alt = alt + 1; subplot(2, 2, alt); hold on; end
    for j = 1:3
        deger = liste{i, 3}(j);
        pp = p;
        o = struct('mod', 'PID', 'KA', p.KA, 'Kp', p.Kp, 'Ki', p.Ki, 'Kd', p.Kd, 'dv', p.dv);
        if any(strcmp(alan, {'tG', 'tE'})), pp.(alan) = deger; else, o.(alan) = deger; end
        oc = o;  oc.dv = 0;  oc.T = 40;                       % calistirma (ruzgarsiz)
        [t, V] = simule(pp, oc);
        g = pp.KE * pp.KG;  Kl = g * pp.KR;
        if o.Ki == 0, ref = g*o.KA*o.Kp / (1 + o.KA*o.Kp*Kl); else, ref = pp.Vref / pp.KR; end
        m = olcum(t, V, ref);
        rz = ruzgar_testi(pp, o);
        if o.Ki == 0
            top = 'geri donmuyor (kalici hata)';
        elseif rz.toparlanma == 0
            top = 'bant disina cikmiyor';
        else
            top = sprintf('%.2f s', rz.toparlanma);
        end
        if abs(ref - 1) > 1e-6, asimYazi = sprintf('kalici hata %%%.1f', (1 - ref)*100); else, asimYazi = sprintf('%%%.2f', m.asim); end
        fprintf('   %-16s %6g | %8s | %8.2f s | %11.2f %% | %s\n', liste{i, 1}, deger, asimYazi, m.ts, rz.sapma, top);
        if any(strcmp(alan, {'tG', 'tE', 'Kd', 'Ki'}))
            k = t <= 8;
            plot(t(k), V(k), 'Color', renk(j, :), 'LineWidth', 1.5 + (j == 2), ...
                'DisplayName', sprintf('%s = %g', alan, deger));
        end
    end
    if any(strcmp(alan, {'tG', 'tE', 'Kd', 'Ki'}))
        plot([0 8], [1 1], 'k:', 'HandleVisibility', 'off');
        grid on; ylim([0 1.6]); xlabel('zaman t (s)'); ylabel('V_t (pu)');
        title(liste{i, 1}); legend('Location', 'southeast');
    end
end
kaydet(f5, '6_parametre_analizi.png');
fprintf('   Grafik: grafikler/6_parametre_analizi.png\n\n');

%% 9) Hedefler ------------------------------------------------------------
fprintf('9) HEDEFLER TUTTU MU? (PID)\n');
h = p.hedef;
yaz = @(ad, istenen, olan, ok) fprintf('   %-34s %-9s %-9s %s\n', ad, istenen, olan, ternary(ok));
yaz('Kalici hata', '0', sprintf('%.2f%%', abs(1-mPID.son)*100), abs(1-mPID.son) < 0.001);
yaz('Asim', sprintf('< %%%g', h.asim_yuzde), sprintf('%.2f%%', mPID.asim), mPID.asim < h.asim_yuzde);
yaz('Oturma suresi (%2)', sprintf('< %g s', h.oturma_s), sprintf('%.2f s', mPID.ts), mPID.ts < h.oturma_s);
yaz('Ruzgar +2 m/s, sapma', sprintf('< %%%g', h.ruzgar_sapma), sprintf('%.2f%%', rPID.sapma), rPID.sapma < h.ruzgar_sapma);
yaz('Ruzgardan sonra toparlanma (%0.5)', sprintf('< %g s', h.toparlanma_s), sprintf('%.2f s', rPID.toparlanma), rPID.toparlanma < h.toparlanma_s);
fprintf('\n');

%% 10) Control System Toolbox ile capraz kontrol ---------------------------
if ~isempty(which('tf')) && license('test', 'Control_Toolbox')
    fprintf('10) CONTROL SYSTEM TOOLBOX ILE CAPRAZ KONTROL\n');
    s  = tf('s');
    Gp = p.KA/(p.tA*s+1) * p.KE/(p.tE*s+1) * p.KG/(p.tG*s+1);   % u -> V_G
    H  = p.KR/(p.tR*s+1);
    Gw = p.Kv/(p.tm*s+1);
    % sadece P
    GH1 = 1/(p.tA*s+1) * p.KE/(p.tE*s+1) * p.KG/(p.tG*s+1) * H;  % KA = 1
    [Gm, ~, Wcg] = margin(GH1);
    fprintf('   margin(): kazanc payi = %.3f (yani KA siniri), kesim frekansi = %.3f rad/s\n', Gm, Wcg);
    TP = feedback(Gp, H);
    sP = stepinfo(TP);
    fprintf('   Sadece P (KA = 10): asim = %.1f %%, oturma = %.2f s, kalici = %.3f pu\n', ...
        sP.Overshoot, sP.SettlingTime, dcgain(TP));
    % PID (turev olculen gerilim uzerinde): u = (Kp + Ki/s) e - Kd s Vs
    C1 = p.Kp + p.Ki/s;
    C  = C1 + p.Kd*s;
    S  = feedback(1, Gp*C*H);                 % 1/(1 + Gp C H)
    Tr = minreal(Gp*C1*S);                    % Vref -> Vt
    Tw = minreal(Gw*S);                       % ruzgar -> Vt
    sPID = stepinfo(Tr);
    fprintf('   PID: asim = %.2f %%, oturma = %.2f s, kalici = %.3f pu\n', ...
        sPID.Overshoot, sPID.SettlingTime, dcgain(Tr));
    fprintf('   pole(): %s\n', mat2str(pole(minreal(S)).', 3));
    [yw, tw] = step(p.dv*Tw, 10);
    fprintf('   PID ruzgar testi: en buyuk sapma = %.2f %%\n', max(yw)*100);
    f6 = figure('Name', 'rlocus', 'Color', 'w');
    rlocus(GH1); axis([-23 5 -9 9]); title('rlocus() ile kok yer (KA = kazanc)');
    kaydet(f6, '7_rlocus_toolbox.png');
    fprintf('   >> Bu sayilar yukaridaki (toolbox''suz) sonuclarla ayni olmali.\n\n');
else
    fprintf('10) Control System Toolbox bulunamadi: capraz kontrol atlandi.\n');
    fprintf('   (Yukaridaki butun sonuclar toolbox''suz, temel MATLAB ile hesaplandi.)\n\n');
end

fprintf('Bitti. Grafikler: %s\n', klasor);

% -------------------------------------------------------------------------
function s = ternary(ok)
if ok, s = 'TUTTU'; else, s = 'TUTMADI'; end
end

function arayuz()
% ARAYUZ  Ruzgar turbini gerilim kontrolu - parametre degistirme arayuzu.
%
% Calistirma: MATLAB'da bu klasore gecin ve komut penceresine
%     arayuz
% yazin. Kaydiricilari oynatinca grafikler ve olcumler hemen degisir.
%
%   Sol grafik : generator ilk calistirildiginda gerilim 0'dan hedefe
%                (1 pu = 400 V) nasil cikiyor.
%   Sag grafik : gerilim otururken ruzgar birden dv kadar artinca ne oluyor.
%
% Denenecekler:
%   - "Sadece P" sec, KA'yi 12.16'nin ustune cikar: sistem kararsiz olur
%     (Routh sonucu).
%   - PID'de Ki'yi 0 yap: kalici hata geri gelir.
%   - Kd'yi 0 yap: asim ve salinim artar.
%
% uifigure + uislider ile programatik olarak yazildi (App Designer
% dosyasi degil). MATLAB R2018a veya daha yenisi gerekir, toolbox gerekmez.

p = model_parametreleri();

f = uifigure('Name', 'Ruzgar turbini gerilim kontrolu - arayuz', ...
    'Position', [60 60 1180 720]);

uilabel(f, 'Position', [15 680 900 30], 'FontSize', 18, 'FontWeight', 'bold', ...
    'Text', 'Ruzgar turbini: gerilim sabitleme kontrolu (AVR)');

% --- Kontrolcu secimi ---
bg = uibuttongroup(f, 'Title', 'Kontrolcu', 'Position', [15 605 310 65], ...
    'SelectionChangedFcn', @(~, ~) guncelle());
rbP   = uiradiobutton(bg, 'Text', 'Sadece P (KA)', 'Position', [10 12 140 22]);
rbPID = uiradiobutton(bg, 'Text', 'PID', 'Position', [170 12 100 22]);
bg.SelectedObject = rbPID;

% --- Kaydiricilar ---
ad     = {'KA', 'Kp', 'Ki', 'Kd', 'dv'};
baslik = {'KA (yukseltec kazanci)', 'Kp (oransal)', 'Ki (integral)', ...
          'Kd (turev)', 'Ruzgar artisi dv [m/s]'};
sinir  = {[0.5 15], [0 3], [0 2], [0 1], [0 4]};
oneri  = [p.KA, p.Kp, p.Ki, p.Kd, p.dv];
lbl = gobjects(1, 5);  sl = gobjects(1, 5);
for k = 1:5
    y = 560 - (k - 1) * 66;
    lbl(k) = uilabel(f, 'Position', [15 y 310 22], 'FontWeight', 'bold');
    sl(k)  = uislider(f, 'Position', [25 y - 8 285 3], 'Limits', sinir{k}, ...
        'Value', oneri(k));
    sl(k).ValueChangingFcn = @(src, ev) guncelle(src, ev.Value);
    sl(k).ValueChangedFcn  = @(~, ~) guncelle();
end

uibutton(f, 'push', 'Text', 'Onerilen degerlere don', 'Position', [15 205 310 30], ...
    'ButtonPushedFcn', @(~, ~) sifirla());

% --- Olcumler ---
pnl = uipanel(f, 'Title', 'Olcumler', 'Position', [15 10 310 185]);
% Not: 'WordWrap' kullanilmadi (R2020b oncesinde yok); satirlar elle bolunuyor.
lblOlc = uilabel(pnl, 'Position', [8 5 295 155], 'FontName', 'Consolas', ...
    'VerticalAlignment', 'top', 'Text', '');

% --- Grafikler ---
ax1 = uiaxes(f, 'Position', [345 365 820 310]);
ax2 = uiaxes(f, 'Position', [345 20 820 330]);

guncelle();

% =====================================================================
    function guncelle(kaynak, deger)
        v = arrayfun(@(s) s.Value, sl);
        if nargin == 2                         % kaydirici surukleniyor
            v(sl == kaynak) = deger;
        end
        KA = v(1); Kp = v(2); Ki = v(3); Kd = v(4); dv = v(5);
        if bg.SelectedObject == rbP, mod = 'P'; else, mod = 'PID'; end

        for j = 1:4
            lbl(j).Text = sprintf('%s: %.2f', baslik{j}, v(j));
        end
        lbl(5).Text = sprintf('%s: %.1f', baslik{5}, dv);
        durum = 'on';  if strcmp(mod, 'P'), durum = 'off'; end
        set(sl(2:4), 'Enable', durum);

        % kararlilik: kapali cevrim kutuplari
        rr = kutuplar(p, mod, KA, Kp, Ki, Kd);
        kararli = all(real(rr) < -1e-6);

        % calistirma cevabi
        g = p.KE * p.KG;  Kl = g * p.KR;
        if strcmp(mod, 'P')
            T = 40; ref = g*KA / (1 + KA*Kl);              % kalici hata var
        elseif Ki == 0
            T = 40; ref = g*KA*Kp / (1 + KA*Kp*Kl);        % PD: kalici hata var
        else
            T = 20; ref = p.Vref / p.KR;                   % integral hatayi sifirlar
        end
        o = struct('mod', mod, 'KA', KA, 'Kp', Kp, 'Ki', Ki, 'Kd', Kd, ...
            'T', T, 'dt', 0.002);
        [t, V] = simule(p, o);

        cla(ax1); hold(ax1, 'on');
        g = t <= 10;
        plot(ax1, t(g), V(g), 'Color', [0.12 0.37 0.60], 'LineWidth', 2);
        plot(ax1, [0 10], [1 1], '--', 'Color', [0.18 0.62 0.35], 'LineWidth', 1.2);
        hold(ax1, 'off'); grid(ax1, 'on');
        xlim(ax1, [0 10]); ylim(ax1, [0 2]);
        xlabel(ax1, 'zaman t (s)'); ylabel(ax1, 'gerilim V_t (pu), 1 pu = 400 V');

        satir = {};
        if kararli
            m = olcum(t, V, ref);
            title(ax1, 'Generator calistirildiginda gerilim', 'Color', 'k');
            if m.ts >= T - 0.1, tsYazi = sprintf('> %g s', T); else, tsYazi = sprintf('%.2f s', m.ts); end
            satir{end+1} = sprintf('Kalici deger : %.3f pu (%3.0f V)', m.son, m.son * p.Vbaz);
            satir{end+1} = sprintf('Asim         : %%%.1f', m.asim);
            satir{end+1} = sprintf('Oturma (%%2)  : %s', tsYazi);

            % ruzgar testi
            rz  = ruzgar_testi(p, struct('mod', mod, 'KA', KA, 'Kp', Kp, 'Ki', Ki, 'Kd', Kd, 'dv', dv));
            yok = ruzgar_testi(p, struct('mod', 'yok', 'dv', dv));
            cla(ax2); hold(ax2, 'on');
            plot(ax2, yok.t, yok.V, '--', 'Color', [0.6 0.6 0.6], 'LineWidth', 1.5);
            plot(ax2, rz.t, rz.V - rz.taban + 1, 'Color', [0.12 0.37 0.60], 'LineWidth', 2);
            plot(ax2, [0 10], [1.02 1.02], ':', 'Color', [0.88 0.66 0], 'LineWidth', 1.5);
            hold(ax2, 'off'); grid(ax2, 'on');
            xlim(ax2, [-1 10]); ylim(ax2, [0.98, 1 + max(0.03, p.Kv * dv * 1.15)]);
            xlabel(ax2, 'zaman (s), ruzgar t = 0 aninda artiyor');
            ylabel(ax2, 'gerilim (pu, oturdugu deger 1''e kaydirildi)');
            title(ax2, sprintf('Ruzgar %.1f m/s artinca', dv), 'Color', 'k');
            try
                legend(ax2, {'kontrolcu yok', 'secilen kontrolcu', '+%2 siniri'}, 'Location', 'northeast');
            catch
            end
            satir{end+1} = sprintf('Ruzgar sapma : +%%%.2f', rz.sapma);
            if strcmp(mod, 'PID') && Ki > 0
                satir{end+1} = sprintf('Toparlanma   : %.2f s (+-%%0.5)', rz.toparlanma);
            end
            satir{end+1} = 'Kararli mi?  : EVET';
        else
            title(ax1, 'KARARSIZ: gerilim buyuyerek salinir', 'Color', [0.77 0.24 0.24]);
            cla(ax2);
            try, legend(ax2, 'off'); catch, end
            title(ax2, 'Sistem kararsiz, ruzgar testi yapilamiyor', 'Color', [0.77 0.24 0.24]);
            satir{end+1} = 'Kararli mi?  : HAYIR';
            satir{end+1} = 'Sagdaki kutup sanal eksenin sagina gecti.';
        end
        satir{end+1} = 'Kutuplar:';
        kutupListe = arrayfun(@kutupMetni, rr.', 'UniformOutput', false);
        for j = 1:2:numel(kutupListe)           % satir basina 2 kutup
            satir{end+1} = ['  ' strjoin(kutupListe(j:min(j+1, end)), ',  ')]; %#ok<AGROW>
        end
        lblOlc.Text = satir;
        drawnow limitrate
    end

    function sifirla()
        for j = 1:5, sl(j).Value = oneri(j); end
        bg.SelectedObject = rbPID;
        guncelle();
    end
end

% -------------------------------------------------------------------------
function s = kutupMetni(z)
if abs(imag(z)) > 1e-3
    s = sprintf('%.2f%+.2fj', real(z), imag(z));
else
    s = sprintf('%.2f', real(z));
end
end

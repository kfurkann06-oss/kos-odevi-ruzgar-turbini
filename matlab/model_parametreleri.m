function p = model_parametreleri()
% MODEL_PARAMETRELERI  Ruzgar turbini gerilim kontrolu (AVR) modelinin
% butun parametreleri tek yerde.
%
%   p = model_parametreleri();
%
% Model (Kisim 2, blok semasi Kisim 3):
%   Yukseltec   G_A(s) = KA / (tA*s + 1)
%   Uyartici    G_E(s) = KE / (tE*s + 1)
%   Generator   G_G(s) = KG / (tG*s + 1)
%   Sensor      H(s)   = KR / (tR*s + 1)
%   Ruzgar      G_W(s) = dw/dv = Kv / (tm*s + 1)   (gerilime eklenir)
%
% Kaynak: yukseltec, uyartici, generator ve sensor degerleri
% H. Saadat, "Power System Analysis" kitabindaki AVR orneginden.
% Ruzgar blogunun degerleri (Kv = 0.03, tm = 2 s) BIZIM KABULUMUZ.
%
% Not: Bu dosyada Turkce karakter kullanilmadi (s, g, i, o, u, c),
% boylece her MATLAB surumunde ve her Windows dil ayarinda acilir.

% --- Yukseltec (amplifier) ---
p.tA = 0.1;      % zaman sabiti [s]
p.KA = 10;       % kazanc (tasarim degiskeni). Routh: 0 < KA < 12.16

% --- Uyartici (exciter) ---
p.KE = 1;
p.tE = 0.4;      % [s]

% --- Generator ---
p.KG = 1;
p.tG = 1.0;      % [s]

% --- Sensor (olcu devresi) ---
p.KR = 1;
p.tR = 0.05;     % [s]

% --- Ruzgar -> mil hizi (bozucu), bizim kabulumuz ---
p.Kv = 0.03;     % 1 m/s ruzgar artisi -> %3 hiz (pu) artisi
p.tm = 2.0;      % rotor ataletinden gelen gecikme [s]

% --- Hedef gerilim ---
p.Vref  = 1;     % 1 pu
p.Vbaz  = 400;   % 1 pu = 400 V

% --- Onerilen PID (Kisim 4) ---
p.Kp = 1;
p.Ki = 0.25;
p.Kd = 0.28;

% --- Ruzgar testi: 10 m/s -> 12 m/s ---
p.dv = 2;        % [m/s]

% --- Tasarim hedefleri (Kisim 1) ---
p.hedef.asim_yuzde     = 10;   % asim < %10
p.hedef.oturma_s       = 2;    % oturma (%2) < 2 s
p.hedef.ruzgar_sapma   = 2;    % ruzgarda sapma < %2
p.hedef.toparlanma_s   = 1;    % +-%0.5 icine donme < 1 s
end

function [r, c] = kutuplar(p, mod, KA, Kp, Ki, Kd)
% KUTUPLAR  Kapali cevrim kutuplarini (karakteristik denklemin koklerini)
% hesaplar. Sadece temel MATLAB (conv, roots) kullanir.
%
%   [r, c] = kutuplar(p, 'P',   KA)
%   [r, c] = kutuplar(p, 'PID', KA, Kp, Ki, Kd)
%
%   r : kokler (kutuplar)
%   c : karakteristik polinomun katsayilari (en yuksek derece once)
%
% Acik cevrim paydasi:
%   D(s) = (tA s+1)(tE s+1)(tG s+1)(tR s+1)
%        = 0.002 s^4 + 0.067 s^3 + 0.615 s^2 + 1.55 s + 1   (kitap degerleri)
% Sadece P :  D(s) + KA*Kl = 0
% PID      :  s*D(s) + KA*Kl*(Kd s^2 + Kp s + Ki) = 0
% PD (Ki=0):  D(s) + KA*Kl*(Kd s + Kp) = 0
% (Kl = KE*KG*KR, bizim modelde 1)

D  = conv(conv([p.tA 1], [p.tE 1]), conv([p.tG 1], [p.tR 1]));
Kl = p.KE * p.KG * p.KR;
if strcmpi(mod, 'P')
    c = D;
    c(end) = c(end) + KA * Kl;
elseif Ki == 0
    % Ki = 0 ise kontrolcu PD olur: s ile carpmaya gerek yok.
    % (Yoksa s = 0'da sahte bir kok cikar ve sistem yanlislikla
    %  "kararsiz" gorunur.)
    c = D + KA * Kl * [0, 0, 0, Kd, Kp];
else
    c = [D, 0] + KA * Kl * [0, 0, 0, Kd, Kp, Ki];
end
r = roots(c);
end

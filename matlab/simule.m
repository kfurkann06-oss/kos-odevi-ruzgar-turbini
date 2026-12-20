function [t, V, X] = simule(p, o)
% SIMULE  Gerilim kontrol sisteminin zaman cevabini hesaplar.
%
%   [t, V] = simule(p, o)
%
%   p : model_parametreleri() ciktisi
%   o : secenekler (struct). Verilmeyen alanlar varsayilan degeri alir:
%       o.mod   'PID' (varsayilan), 'P' (sadece yukseltec kazanci KA)
%               veya 'yok' (kontrolcu yok, uyartim sabit)
%       o.KA, o.Kp, o.Ki, o.Kd   kazanclar (varsayilan: p'deki degerler)
%       o.dv    ruzgar artisi [m/s] (varsayilan 0)
%       o.tdv   ruzgarin arttigi an [s] (varsayilan 0)
%       o.T     simulasyon suresi [s] (varsayilan 10)
%       o.dt    zaman adimi [s] (varsayilan 0.001)
%       o.denge true ise sistem oturmus halden (V = hedef) baslar.
%               false ise generator 0 V'tan calistirilir (basamak cevabi).
%
%   t : zaman vektoru [s]
%   V : generator cikis gerilimi Vt [pu]  (1 pu = 400 V)
%   X : butun durumlar [xA xE xG dw Vs I]  (her satir bir an)
%
% YONTEM (toolbox gerekmez):
%   Durum denklemi  dx/dt = A*x + B*[r; v]  kurulur.
%   Girisler her adimda sabit kaldigi icin cozum TAM olarak ayriklastirilir:
%       x(k+1) = Ad*x(k) + Bd*[r; v(k)],  [Ad Bd; 0 I] = expm([A B; 0 0]*dt)
%   expm temel MATLAB fonksiyonudur. Sonuc, HTML dosyasindaki RK4
%   simulasyonuyla ayni cikar (Claude node.js ile karsilastirdi).
%
% Durumlar:
%   x1 = xA  yukseltec cikisi
%   x2 = xE  uyartici cikisi (uyartim gerilimi)
%   x3 = xG  generatorun uyartimdan gelen gerilimi
%   x4 = dw  ruzgar yuzunden mil hizindaki artis (pu)
%   x5 = Vs  sensorun olctugu gerilim
%   x6 = I   hatanin integrali (sadece PID)
%   Cikis gerilimi:  Vt = xG + dw
%
% PID kurali (turev, olculen gerilim uzerinden; referans sicramasinda
% "turev vurusu" olmasin diye):
%   u = Kp*e + Ki*I - Kd*dVs/dt ,   e = Vref - Vs

if nargin < 2, o = struct(); end
o = varsayilan(o, 'mod', 'PID');
o = varsayilan(o, 'KA', p.KA);
o = varsayilan(o, 'Kp', p.Kp);
o = varsayilan(o, 'Ki', p.Ki);
o = varsayilan(o, 'Kd', p.Kd);
o = varsayilan(o, 'dv', 0);
o = varsayilan(o, 'tdv', 0);
o = varsayilan(o, 'T', 10);
o = varsayilan(o, 'dt', 0.001);
o = varsayilan(o, 'denge', false);

[A, B] = durum_matrisleri(p, o);

% Tam ayriklastirma (zero-order hold)
n = size(A, 1);
M  = expm([A, B; zeros(2, n + 2)] * o.dt);
Ad = M(1:n, 1:n);
Bd = M(1:n, n+1:n+2);

N = round(o.T / o.dt);
t = (0:N)' * o.dt;
X = nan(N + 1, n);

% Baslangic durumu
if strcmpi(o.mod, 'yok')
    x = [1; 1; 1; 0; p.KR; 0];          % uyartim sabit, V = 1 pu
elseif o.denge
    x = denge_durumu(p, o);
else
    x = zeros(n, 1);                     % generator 0 V'tan calisiyor
end

r = p.Vref;
X(1, :) = x';
for k = 1:N
    if o.dv ~= 0 && t(k) >= o.tdv - 1e-9
        v = o.dv;
    else
        v = 0;
    end
    x = Ad * x + Bd * [r; v];
    if any(~isfinite(x)) || abs(x(3)) > 1e3   % kararsiz: buyuyerek kaciyor
        break
    end
    X(k + 1, :) = x';
end
V = X(:, 3) + X(:, 4);
end

% -------------------------------------------------------------------------
function [A, B] = durum_matrisleri(p, o)
% dx/dt = A*x + B*[r; v]
A = zeros(6);  B = zeros(6, 2);
% sensor: dVs/dt = (-Vs + KR*(xG + dw)) / tR
rVs = [0, 0, p.KR/p.tR, p.KR/p.tR, -1/p.tR, 0];
A(5, :) = rVs;
% ruzgar: d(dw)/dt = (-dw + Kv*v) / tm
A(4, 4) = -1/p.tm;   B(4, 2) = p.Kv/p.tm;

switch upper(o.mod)
    case 'YOK'
        return                          % uyartim sabit: xA, xE, xG degismez
    case 'P'
        ux = [0, 0, 0, 0, -1, 0];       % u = e = r - Vs
        ur = 1;
    case 'PID'
        ux = [0, 0, 0, 0, -o.Kp, o.Ki] - o.Kd * rVs;
        ur = o.Kp;
        A(6, 5) = -1;  B(6, 1) = 1;     % dI/dt = e = r - Vs
    otherwise
        error('simule: mod ''P'', ''PID'' veya ''yok'' olmali.');
end
% yukseltec: dxA/dt = (-xA + KA*u) / tA
A(1, :) = o.KA * ux / p.tA;   A(1, 1) = A(1, 1) - 1/p.tA;
B(1, 1) = o.KA * ur / p.tA;
% uyartici: dxE/dt = (-xE + KE*xA) / tE
A(2, 1) = p.KE/p.tE;  A(2, 2) = -1/p.tE;
% generator: dxG/dt = (-xG + KG*xE) / tG
A(3, 2) = p.KG/p.tG;  A(3, 3) = -1/p.tG;
end

% -------------------------------------------------------------------------
function x = denge_durumu(p, o)
% Ruzgar sabitken (v = 0) sistemin oturdugu durum.
g = p.KE * p.KG;
I = 0;
if strcmpi(o.mod, 'P')
    xG = g*o.KA / (1 + g*o.KA*p.KR);
elseif o.Ki ~= 0                        % PID: integral hatayi sifirlar
    xG = p.Vref / p.KR;
    I  = (xG / g / o.KA) / o.Ki;        % u = xA/KA = Ki*I
else                                    % PD: integral yok
    xG = g*o.KA*o.Kp / (1 + g*o.KA*o.Kp*p.KR);
end
xE = xG / p.KG;
xA = xE / p.KE;
x  = [xA; xE; xG; 0; p.KR*xG; I];
end

% -------------------------------------------------------------------------
function o = varsayilan(o, alan, deger)
if ~isfield(o, alan) || isempty(o.(alan))
    o.(alan) = deger;
end
end

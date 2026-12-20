function r = ruzgar_testi(p, o)
% RUZGAR_TESTI  Gerilim oturmusken ruzgar birden artinca ne oluyor?
%
%   r = ruzgar_testi(p, o)
%
%   o : simule() secenekleri (mod, KA, Kp, Ki, Kd, dv). Sure ayarlari
%       burada verilir: sistem oturmus halden baslar, ruzgar t = 1 s'de
%       dv kadar artar, toplam 11 s simule edilir.
%
%   r.t, r.V      : zaman ve gerilim (t = 0 ruzgarin arttigi an)
%   r.taban       : ruzgardan onceki gerilim [pu]
%   r.sapma       : en buyuk sapma [%]  = max(V - taban) / 1 pu * 100
%   r.toparlanma  : gerilimin tabanin +-%0.5 bandina son kez girdigi an [s]
%                   (bant hic asilmazsa 0). Sadece PID'de anlamli; P'de
%                   gerilim eski degerine donmez.

if nargin < 2, o = struct(); end
o.tdv   = 1;
o.T     = 11;
o.denge = true;
if ~isfield(o, 'dv'), o.dv = p.dv; end
[t, V] = simule(p, o);

r.taban = V(1);
r.t = t - o.tdv;                 % ruzgarin arttigi an = 0
r.V = V;
sonra = r.t >= 0;
r.sapma = max(V(sonra) - r.taban) * 100;   % pu cinsinden, 1 pu = %100
disari = find(sonra & abs(V - r.taban) > 0.005, 1, 'last');
if isempty(disari)
    r.toparlanma = 0;
else
    r.toparlanma = r.t(disari);
end
end

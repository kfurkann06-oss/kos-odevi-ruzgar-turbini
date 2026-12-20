function m = olcum(t, V, ref)
% OLCUM  Basamak cevabindan asim ve oturma suresini olcer.
%
%   m = olcum(t, V, ref)
%
%   ref : hedef (kalici) deger. PID icin 1, sadece P icin KA/(1+KA).
%   m.son    : son (kalici) deger [pu]
%   m.tepe   : en yuksek deger [pu]
%   m.asim   : asim [%] = (tepe - son) / son * 100
%   m.ts     : oturma suresi [s]: cevabin ref'in +-%2 bandindan
%              son kez ciktigi an (bundan sonra bir daha cikmiyor)
%
% Bu tanimlar HTML dosyasindaki olcum() fonksiyonuyla aynidir.

ok = isfinite(V);
t = t(ok);  V = V(ok);
m.son  = V(end);
m.tepe = max(V);
m.asim = max(0, (m.tepe - m.son) / m.son * 100);
disari = find(abs(V - ref) > 0.02 * abs(ref), 1, 'last');
if isempty(disari)
    m.ts = 0;
else
    m.ts = t(disari);
end
end

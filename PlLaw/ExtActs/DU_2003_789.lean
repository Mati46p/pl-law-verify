import PlLaw.Ext

/-! DU/2003/789: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_789
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨57, "DU/2011/13"⟩, ⟨68, "DU/1997/24"⟩, ⟨68, "DU/2003/1568"⟩, ⟨98, "DU/2011/13"⟩, ⟨99, "DU/2011/13"⟩, ⟨100, "DU/2011/13"⟩, ⟨101, "DU/2011/13"⟩, ⟨104, "DU/2011/13"⟩, ⟨105, "DU/2011/13"⟩, ⟨170, "DU/1993/211"⟩, ⟨231, "DU/2009/100"⟩, ⟨305, "DU/2003/717"⟩, ⟨309, "DU/2018/1089"⟩, ⟨311, "DU/1960/168"⟩, ⟨314, "DU/1989/163"⟩, ⟨318, "DU/1997/741"⟩, ⟨319, "DU/1989/163"⟩, ⟨324, "DU/2005/1399"⟩, ⟨324, "DU/1989/163"⟩, ⟨329, "DU/2003/1568"⟩, ⟨330, "DU/2003/717"⟩, ⟨337, "DU/2017/1566"⟩, ⟨342, "DU/1997/741"⟩, ⟨345, "DU/2000/948"⟩, ⟨348, "DU/1960/168"⟩, ⟨357, "DU/2001/627"⟩, ⟨371, "DU/1997/741"⟩, ⟨375, "DU/1960/168"⟩, ⟨378, "DU/1960/168"⟩, ⟨379, "DU/2008/1227"⟩, ⟨403, "DU/1994/414"⟩, ⟨413, "DU/1997/741"⟩, ⟨427, "DU/2001/733"⟩, ⟨454, "DU/1997/741"⟩, ⟨462, "DU/1985/60"⟩, ⟨464, "DU/2017/1566"⟩, ⟨466, "DU/1964/93"⟩, ⟨468, "DU/1991/444"⟩, ⟨472, "DU/1995/78"⟩, ⟨473, "DU/2004/880"⟩, ⟨476, "DU/2014/40"⟩, ⟨477, "DU/2014/40"⟩, ⟨490, "DU/1960/168"⟩, ⟨491, "DU/1960/168"⟩, ⟨494, "DU/2008/1227"⟩, ⟨499, "DU/1997/741"⟩, ⟨501, "DU/2015/1777"⟩, ⟨503, "DU/2017/1566"⟩, ⟨518, "DU/2016/542"⟩, ⟨521, "DU/2016/542"⟩, ⟨521, "DU/2024/731"⟩, ⟨560, "DU/1964/93"⟩, ⟨699, "DU/1960/168"⟩, ⟨726, "DU/1960/168"⟩, ⟨732, "DU/1964/296"⟩, ⟨763, "DU/2017/2361"⟩, ⟨777, "DU/1984/272"⟩, ⟨789, "DU/2018/646"⟩, ⟨849, "DU/2016/1823"⟩, ⟨852, "DU/2016/1823"⟩, ⟨875, "DU/2016/1823"⟩, ⟨888, "DU/2016/1823"⟩, ⟨984, "DU/2016/542"⟩, ⟨1135, "DU/1997/553"⟩, ⟨1175, "DU/2018/646"⟩, ⟨1314, "DU/1974/141"⟩, ⟨1315, "DU/1974/141"⟩, ⟨1321, "DU/1974/141"⟩, ⟨1375, "DU/2001/1198"⟩, ⟨1392, "DU/2001/1198"⟩, ⟨1540, "DU/2016/542"⟩, ⟨1554, "DU/1960/168"⟩, ⟨1742, "DU/2016/542"⟩, ⟨1743, "DU/2016/542"⟩, ⟨1794, "DU/2016/542"⟩, ⟨1860, "DU/2005/565"⟩, ⟨1937, "DU/2016/542"⟩, ⟨1942, "DU/2016/542"⟩, ⟨1956, "DU/2016/542"⟩, ⟨1957, "DU/2016/542"⟩, ⟨1961, "DU/2016/542"⟩, ⟨1962, "DU/2016/542"⟩, ⟨1963, "DU/2016/542"⟩, ⟨1970, "DU/2016/542"⟩, ⟨1972, "DU/2016/542"⟩, ⟨2046, "DU/2011/13"⟩, ⟨2048, "DU/1974/141"⟩, ⟨2086, "DU/2002/1204"⟩, ⟨2103, "DU/1974/141"⟩, ⟨2135, "DU/1974/141"⟩, ⟨2140, "DU/1974/141"⟩, ⟨2145, "DU/1974/141"⟩, ⟨2146, "DU/1982/214"⟩, ⟨2245, "DU/2011/13"⟩, ⟨2249, "DU/2019/2019"⟩, ⟨2249, "DU/2016/1920"⟩, ⟨2249, "DU/2011/13"⟩, ⟨2572, "DU/2007/331"⟩, ⟨2667, "DU/1995/78"⟩, ⟨2681, "DU/1997/484"⟩, ⟨2685, "DU/2009/1240"⟩, ⟨2687, "DU/2009/1240"⟩, ⟨2710, "DU/2011/13"⟩, ⟨2720, "DU/2009/1240"⟩, ⟨2722, "DU/2006/1658"⟩, ⟨2727, "DU/2009/1240"⟩, ⟨2732, "DU/2008/1227"⟩, ⟨2732, "DU/2006/1658"⟩, ⟨2772, "DU/2018/646"⟩, ⟨2803, "DU/1998/887"⟩, ⟨2878, "DU/1985/60"⟩, ⟨2884, "DU/1997/553"⟩, ⟨2918, "DU/2013/628"⟩, ⟨2919, "DU/2013/628"⟩, ⟨2920, "DU/2013/628"⟩, ⟨2978, "DU/2017/2361"⟩, ⟨2997, "DU/2017/2361"⟩, ⟨2999, "DU/2019/2019"⟩, ⟨3024, "DU/2003/789"⟩, ⟨3095, "DU/2024/731"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3020, "DU/1997/591"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_789

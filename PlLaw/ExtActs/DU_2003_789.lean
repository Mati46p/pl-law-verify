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
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨59, "DU/2011/13"⟩, ⟨70, "DU/1997/24"⟩, ⟨70, "DU/2003/1568"⟩, ⟨100, "DU/2011/13"⟩, ⟨101, "DU/2011/13"⟩, ⟨102, "DU/2011/13"⟩, ⟨103, "DU/2011/13"⟩, ⟨106, "DU/2011/13"⟩, ⟨107, "DU/2011/13"⟩, ⟨171, "DU/1993/211"⟩, ⟨233, "DU/2009/100"⟩, ⟨307, "DU/2003/717"⟩, ⟨311, "DU/2018/1089"⟩, ⟨313, "DU/1960/168"⟩, ⟨316, "DU/1989/163"⟩, ⟨320, "DU/1997/741"⟩, ⟨321, "DU/1989/163"⟩, ⟨326, "DU/2005/1399"⟩, ⟨327, "DU/1989/163"⟩, ⟨333, "DU/2003/1568"⟩, ⟨334, "DU/2003/717"⟩, ⟨341, "DU/2017/1566"⟩, ⟨346, "DU/1997/741"⟩, ⟨349, "DU/2000/948"⟩, ⟨352, "DU/1960/168"⟩, ⟨361, "DU/2001/627"⟩, ⟨375, "DU/1997/741"⟩, ⟨379, "DU/1960/168"⟩, ⟨382, "DU/1960/168"⟩, ⟨383, "DU/2008/1227"⟩, ⟨406, "DU/1994/414"⟩, ⟨420, "DU/1997/741"⟩, ⟨434, "DU/2001/733"⟩, ⟨444, "DU/2008/1227"⟩, ⟨474, "DU/2001/733"⟩, ⟨475, "DU/2001/733"⟩, ⟨477, "DU/1997/741"⟩, ⟨485, "DU/1985/60"⟩, ⟨487, "DU/2017/1566"⟩, ⟨489, "DU/1964/93"⟩, ⟨491, "DU/1991/444"⟩, ⟨499, "DU/1995/78"⟩, ⟨500, "DU/2004/880"⟩, ⟨503, "DU/2014/40"⟩, ⟨504, "DU/2014/40"⟩, ⟨519, "DU/1960/168"⟩, ⟨520, "DU/1960/168"⟩, ⟨523, "DU/2008/1227"⟩, ⟨528, "DU/1997/741"⟩, ⟨530, "DU/2015/1777"⟩, ⟨532, "DU/2017/1566"⟩, ⟨538, "DU/2017/1566"⟩, ⟨539, "DU/2003/717"⟩, ⟨540, "DU/1994/414"⟩, ⟨541, "DU/2011/981"⟩, ⟨542, "DU/2008/1227"⟩, ⟨553, "DU/2016/542"⟩, ⟨556, "DU/2016/542"⟩, ⟨557, "DU/2024/731"⟩, ⟨596, "DU/1964/93"⟩, ⟨735, "DU/1960/168"⟩, ⟨761, "DU/1960/168"⟩, ⟨767, "DU/1964/296"⟩, ⟨798, "DU/2017/2361"⟩, ⟨812, "DU/1984/272"⟩, ⟨820, "DU/2016/542"⟩, ⟨824, "DU/2018/646"⟩, ⟨874, "DU/1998/1118"⟩, ⟨883, "DU/2016/1823"⟩, ⟨886, "DU/2016/1823"⟩, ⟨909, "DU/2016/1823"⟩, ⟨922, "DU/2016/1823"⟩, ⟨1017, "DU/2016/542"⟩, ⟨1166, "DU/1997/553"⟩, ⟨1205, "DU/2018/646"⟩, ⟨1343, "DU/1974/141"⟩, ⟨1344, "DU/1974/141"⟩, ⟨1350, "DU/1974/141"⟩, ⟨1401, "DU/2001/1198"⟩, ⟨1419, "DU/2001/1198"⟩, ⟨1565, "DU/2016/542"⟩, ⟨1579, "DU/1960/168"⟩, ⟨1765, "DU/2016/542"⟩, ⟨1766, "DU/2016/542"⟩, ⟨1816, "DU/2016/542"⟩, ⟨1881, "DU/2005/565"⟩, ⟨1957, "DU/2016/542"⟩, ⟨1958, "DU/2016/542"⟩, ⟨1962, "DU/2016/542"⟩, ⟨1976, "DU/2016/542"⟩, ⟨1977, "DU/2016/542"⟩, ⟨1980, "DU/2016/542"⟩, ⟨1981, "DU/2016/542"⟩, ⟨1982, "DU/2016/542"⟩, ⟨1983, "DU/2016/542"⟩, ⟨1990, "DU/2016/542"⟩, ⟨1992, "DU/2016/542"⟩, ⟨2066, "DU/2011/13"⟩, ⟨2068, "DU/1974/141"⟩, ⟨2105, "DU/2002/1204"⟩, ⟨2121, "DU/1974/141"⟩, ⟨2153, "DU/1974/141"⟩, ⟨2158, "DU/1974/141"⟩, ⟨2163, "DU/1974/141"⟩, ⟨2164, "DU/1982/214"⟩, ⟨2262, "DU/2011/13"⟩, ⟨2266, "DU/2019/2019"⟩, ⟨2266, "DU/2016/1920"⟩, ⟨2266, "DU/2011/13"⟩, ⟨2599, "DU/2007/331"⟩, ⟨2693, "DU/1995/78"⟩, ⟨2707, "DU/1997/484"⟩, ⟨2711, "DU/2009/1240"⟩, ⟨2713, "DU/2009/1240"⟩, ⟨2736, "DU/2011/13"⟩, ⟨2746, "DU/2009/1240"⟩, ⟨2748, "DU/2006/1658"⟩, ⟨2753, "DU/2009/1240"⟩, ⟨2758, "DU/2008/1227"⟩, ⟨2758, "DU/2006/1658"⟩, ⟨2798, "DU/2018/646"⟩, ⟨2829, "DU/1998/887"⟩, ⟨2881, "DU/2003/1568"⟩, ⟨2904, "DU/1985/60"⟩, ⟨2910, "DU/1997/553"⟩, ⟨2943, "DU/2013/628"⟩, ⟨2944, "DU/2013/628"⟩, ⟨2945, "DU/2013/628"⟩, ⟨3003, "DU/2017/2361"⟩, ⟨3022, "DU/2017/2361"⟩, ⟨3024, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3048, "DU/1997/591"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_789

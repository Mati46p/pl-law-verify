import PlLaw.Ext

/-! DU/2003/535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1085" => .obowiazujacy
  | "DU/2025/1170" => .obowiazujacy
  | "DU/2025/1172" => .obowiazujacy
  | "DU/2026/331" => .obowiazujacy
  | "DU/2026/340" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1964/93"⟩, ⟨31, "DU/2018/1629"⟩, ⟨60, "DU/2000/1037"⟩, ⟨105, "DU/1964/93"⟩, ⟨107, "DU/1964/296"⟩, ⟨116, "DU/1964/296"⟩, ⟨123, "DU/2001/1351"⟩, ⟨124, "DU/2005/1539"⟩, ⟨157, "DU/1964/93"⟩, ⟨159, "DU/2005/1398"⟩, ⟨173, "DU/1964/296"⟩, ⟨198, "DU/1964/296"⟩, ⟨200, "DU/1964/296"⟩, ⟨239, "DU/2005/1539"⟩, ⟨241, "DU/2024/1221"⟩, ⟨255, "DU/1996/703"⟩, ⟨280, "DU/1964/93"⟩, ⟨317, "DU/1964/296"⟩, ⟨328, "DU/1964/296"⟩, ⟨331, "DU/1997/926"⟩, ⟨332, "DU/2004/593"⟩, ⟨333, "DU/2004/593"⟩, ⟨343, "DU/2004/1546"⟩, ⟨343, "DU/2000/1252"⟩, ⟨344, "DU/2000/1252"⟩, ⟨345, "DU/2000/1252"⟩, ⟨360, "DU/2000/1252"⟩, ⟨407, "DU/2004/871"⟩, ⟨411, "DU/2001/1351"⟩, ⟨412, "DU/2005/1538"⟩, ⟨425, "DU/2004/871"⟩, ⟨431, "DU/2005/1538"⟩, ⟨435, "DU/2004/871"⟩, ⟨440, "DU/2001/27"⟩, ⟨475, "DU/1964/93"⟩, ⟨504, "DU/1974/141"⟩, ⟨505, "DU/1974/141"⟩, ⟨535, "DU/1964/59"⟩, ⟨571, "DU/1964/93"⟩, ⟨576, "DU/1964/93"⟩, ⟨589, "DU/2004/871"⟩, ⟨606, "DU/1964/296"⟩, ⟨627, "DU/1964/296"⟩, ⟨667, "DU/2016/2259"⟩, ⟨668, "DU/2022/655"⟩, ⟨777, "DU/1964/296"⟩, ⟨787, "DU/2005/1539"⟩, ⟨788, "DU/2005/1539"⟩, ⟨820, "DU/2012/1529"⟩, ⟨821, "DU/2020/2320"⟩, ⟨829, "DU/1964/296"⟩, ⟨830, "DU/1964/296"⟩, ⟨831, "DU/1964/296"⟩, ⟨840, "DU/1964/93"⟩, ⟨870, "DU/1964/93"⟩, ⟨886, "DU/2015/978"⟩, ⟨900, "DU/2015/978"⟩, ⟨903, "DU/2015/978"⟩, ⟨946, "DU/1964/296"⟩, ⟨966, "DU/1964/93"⟩, ⟨975, "DU/1964/296"⟩, ⟨985, "DU/1964/296"⟩, ⟨986, "DU/2010/1228"⟩, ⟨1016, "DU/1964/296"⟩, ⟨1067, "DU/1964/296"⟩, ⟨1108, "DU/1964/296"⟩, ⟨1141, "DU/1991/350"⟩, ⟨1141, "DU/1992/86"⟩, ⟨1177, "DU/1964/296"⟩, ⟨1201, "DU/1964/296"⟩, ⟨1228, "DU/2015/978"⟩, ⟨1264, "DU/1964/296"⟩, ⟨1277, "DU/1974/141"⟩, ⟨1290, "DU/1964/93"⟩, ⟨1311, "DU/1996/703"⟩, ⟨1317, "DU/1996/703"⟩, ⟨1333, "DU/2004/871"⟩, ⟨1337, "DU/2005/1538"⟩, ⟨1338, "DU/2005/1538"⟩, ⟨1357, "DU/1998/887"⟩, ⟨1370, "DU/2005/1538"⟩, ⟨1371, "DU/2005/1538"⟩, ⟨1434, "DU/1964/296"⟩, ⟨1438, "DU/1964/296"⟩, ⟨1457, "DU/1983/173"⟩, ⟨1457, "DU/1964/296"⟩, ⟨1588, "DU/1964/296"⟩, ⟨1607, "DU/2012/1529"⟩, ⟨1607, "DU/2020/2320"⟩, ⟨1716, "DU/2021/1177"⟩, ⟨1725, "DU/2015/978"⟩, ⟨1733, "DU/1982/147"⟩, ⟨1739, "DU/1982/147"⟩, ⟨1762, "DU/2015/978"⟩, ⟨1812, "DU/1997/939"⟩, ⟨1819, "DU/1982/147"⟩, ⟨1831, "DU/2016/996"⟩, ⟨1832, "DU/2016/996"⟩, ⟨1839, "DU/2016/996"⟩, ⟨1840, "DU/2016/996"⟩, ⟨1842, "DU/2016/996"⟩, ⟨1848, "DU/1997/939"⟩, ⟨1878, "DU/1997/940"⟩, ⟨1888, "DU/2004/871"⟩, ⟨1969, "DU/2005/1538"⟩, ⟨2008, "DU/2005/1538"⟩, ⟨2077, "DU/2015/238"⟩, ⟨2311, "DU/2012/1529"⟩, ⟨2318, "DU/2015/978"⟩, ⟨2341, "DU/2015/978"⟩, ⟨2349, "DU/2005/1539"⟩, ⟨2366, "DU/2002/1800"⟩, ⟨2368, "DU/2025/1085"⟩, ⟨2368, "DU/2026/340"⟩, ⟨2370, "DU/2025/1172"⟩, ⟨2371, "DU/2026/331"⟩, ⟨2374, "DU/2025/1170"⟩, ⟨2375, "DU/2015/978"⟩, ⟨2377, "DU/2019/55"⟩, ⟨2379, "DU/2026/340"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_535

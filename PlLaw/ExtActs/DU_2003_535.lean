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
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1964/93"⟩, ⟨31, "DU/2018/1629"⟩, ⟨61, "DU/2000/1037"⟩, ⟨106, "DU/1964/93"⟩, ⟨108, "DU/1964/296"⟩, ⟨117, "DU/1964/296"⟩, ⟨124, "DU/2001/1351"⟩, ⟨125, "DU/2005/1539"⟩, ⟨158, "DU/1964/93"⟩, ⟨160, "DU/2005/1398"⟩, ⟨174, "DU/1964/296"⟩, ⟨198, "DU/1964/296"⟩, ⟨200, "DU/1964/296"⟩, ⟨239, "DU/2005/1539"⟩, ⟨241, "DU/2024/1221"⟩, ⟨255, "DU/1996/703"⟩, ⟨280, "DU/1964/93"⟩, ⟨317, "DU/1964/296"⟩, ⟨328, "DU/1964/296"⟩, ⟨331, "DU/1997/926"⟩, ⟨332, "DU/2004/593"⟩, ⟨333, "DU/2004/593"⟩, ⟨344, "DU/2004/1546"⟩, ⟨344, "DU/2000/1252"⟩, ⟨345, "DU/2000/1252"⟩, ⟨346, "DU/2000/1252"⟩, ⟨360, "DU/2000/1252"⟩, ⟨407, "DU/2004/871"⟩, ⟨411, "DU/2001/1351"⟩, ⟨412, "DU/2005/1538"⟩, ⟨424, "DU/2004/871"⟩, ⟨430, "DU/2005/1538"⟩, ⟨434, "DU/2004/871"⟩, ⟨439, "DU/2001/27"⟩, ⟨474, "DU/1964/93"⟩, ⟨503, "DU/1974/141"⟩, ⟨504, "DU/1974/141"⟩, ⟨534, "DU/1964/59"⟩, ⟨570, "DU/1964/93"⟩, ⟨575, "DU/1964/93"⟩, ⟨588, "DU/2004/871"⟩, ⟨605, "DU/1964/296"⟩, ⟨626, "DU/1964/296"⟩, ⟨666, "DU/2016/2259"⟩, ⟨667, "DU/2022/655"⟩, ⟨775, "DU/1964/296"⟩, ⟨785, "DU/2005/1539"⟩, ⟨786, "DU/2005/1539"⟩, ⟨818, "DU/2012/1529"⟩, ⟨819, "DU/2020/2320"⟩, ⟨827, "DU/1964/296"⟩, ⟨828, "DU/1964/296"⟩, ⟨829, "DU/1964/296"⟩, ⟨839, "DU/1964/93"⟩, ⟨842, "DU/2005/1398"⟩, ⟨869, "DU/1964/93"⟩, ⟨885, "DU/2015/978"⟩, ⟨898, "DU/2015/978"⟩, ⟨899, "DU/2015/978"⟩, ⟨902, "DU/2015/978"⟩, ⟨945, "DU/1964/296"⟩, ⟨965, "DU/1964/93"⟩, ⟨974, "DU/1964/296"⟩, ⟨984, "DU/1964/296"⟩, ⟨985, "DU/2010/1228"⟩, ⟨1015, "DU/1964/296"⟩, ⟨1067, "DU/1964/296"⟩, ⟨1108, "DU/1964/296"⟩, ⟨1141, "DU/1991/350"⟩, ⟨1141, "DU/1992/86"⟩, ⟨1177, "DU/1964/296"⟩, ⟨1201, "DU/1964/296"⟩, ⟨1228, "DU/2015/978"⟩, ⟨1264, "DU/1964/296"⟩, ⟨1277, "DU/1974/141"⟩, ⟨1290, "DU/1964/93"⟩, ⟨1311, "DU/1996/703"⟩, ⟨1317, "DU/1996/703"⟩, ⟨1333, "DU/2004/871"⟩, ⟨1337, "DU/2005/1538"⟩, ⟨1338, "DU/2005/1538"⟩, ⟨1357, "DU/1998/887"⟩, ⟨1370, "DU/2005/1538"⟩, ⟨1371, "DU/2005/1538"⟩, ⟨1434, "DU/1964/296"⟩, ⟨1438, "DU/1964/296"⟩, ⟨1457, "DU/1983/173"⟩, ⟨1457, "DU/1964/296"⟩, ⟨1586, "DU/1964/296"⟩, ⟨1605, "DU/2012/1529"⟩, ⟨1605, "DU/2020/2320"⟩, ⟨1714, "DU/2021/1177"⟩, ⟨1723, "DU/2015/978"⟩, ⟨1731, "DU/1982/147"⟩, ⟨1737, "DU/1982/147"⟩, ⟨1760, "DU/2015/978"⟩, ⟨1810, "DU/1997/939"⟩, ⟨1817, "DU/1982/147"⟩, ⟨1829, "DU/2016/996"⟩, ⟨1830, "DU/2016/996"⟩, ⟨1838, "DU/2016/996"⟩, ⟨1839, "DU/2016/996"⟩, ⟨1841, "DU/2016/996"⟩, ⟨1847, "DU/1997/939"⟩, ⟨1877, "DU/1997/940"⟩, ⟨1887, "DU/2004/871"⟩, ⟨1967, "DU/2005/1538"⟩, ⟨2006, "DU/2005/1538"⟩, ⟨2073, "DU/2015/238"⟩, ⟨2305, "DU/2012/1529"⟩, ⟨2312, "DU/2015/978"⟩, ⟨2335, "DU/2015/978"⟩, ⟨2341, "DU/2005/1539"⟩, ⟨2370, "DU/2002/1800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_535

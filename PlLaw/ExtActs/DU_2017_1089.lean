import PlLaw.Ext

/-! DU/2017/1089: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1089
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/649" => .uchylony
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2014/1195" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/1863" => .obowiazujacy
  | "DU/2024/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1994/591"⟩, ⟨12, "DU/1994/591"⟩, ⟨14, "DU/1994/591"⟩, ⟨17, "DU/1997/939"⟩, ⟨18, "DU/2015/1844"⟩, ⟨19, "DU/2011/1175"⟩, ⟨20, "DU/1997/934"⟩, ⟨21, "DU/2004/1546"⟩, ⟨23, "DU/2005/1538"⟩, ⟨24, "DU/2012/855"⟩, ⟨25, "DU/2000/1252"⟩, ⟨36, "DU/1994/591"⟩, ⟨183, "DU/2018/1668"⟩, ⟨187, "DU/2002/1204"⟩, ⟨227, "DU/1994/591"⟩, ⟨306, "DU/1960/168"⟩, ⟨354, "DU/2002/1204"⟩, ⟨360, "DU/2002/1204"⟩, ⟨367, "DU/2002/1204"⟩, ⟨369, "DU/2002/1204"⟩, ⟨458, "DU/2002/1204"⟩, ⟨535, "DU/1966/151"⟩, ⟨537, "DU/1997/926"⟩, ⟨540, "DU/1997/926"⟩, ⟨541, "DU/1960/168"⟩, ⟨643, "DU/1960/168"⟩, ⟨644, "DU/1960/168"⟩, ⟨662, "DU/1960/168"⟩, ⟨663, "DU/1960/168"⟩, ⟨746, "DU/2005/1538"⟩, ⟨754, "DU/2005/1538"⟩, ⟨755, "DU/2005/1538"⟩, ⟨802, "DU/1997/926"⟩, ⟨847, "DU/2005/1539"⟩, ⟨851, "DU/1994/591"⟩, ⟨865, "DU/1997/934"⟩, ⟨874, "DU/1994/591"⟩, ⟨889, "DU/1994/591"⟩, ⟨891, "DU/1994/591"⟩, ⟨948, "DU/1960/168"⟩, ⟨1010, "DU/1974/141"⟩, ⟨1017, "DU/2006/1592"⟩, ⟨1024, "DU/2006/1592"⟩, ⟨1026, "DU/2018/1668"⟩, ⟨1036, "DU/2006/1592"⟩, ⟨1059, "DU/2016/2259"⟩, ⟨1079, "DU/2006/1592"⟩, ⟨1084, "DU/2002/1204"⟩, ⟨1119, "DU/2005/1538"⟩, ⟨1140, "DU/2009/1240"⟩, ⟨1178, "DU/1960/168"⟩, ⟨1184, "DU/1960/168"⟩, ⟨1185, "DU/1960/168"⟩, ⟨1189, "DU/1960/168"⟩, ⟨1190, "DU/1960/168"⟩, ⟨1197, "DU/2005/1538"⟩, ⟨1289, "DU/1960/168"⟩, ⟨1296, "DU/2002/1204"⟩, ⟨1301, "DU/2018/646"⟩, ⟨1302, "DU/2018/646"⟩, ⟨1307, "DU/2018/646"⟩, ⟨1315, "DU/2002/1204"⟩, ⟨1319, "DU/2002/1204"⟩, ⟨1320, "DU/2002/1204"⟩, ⟨1321, "DU/2002/1204"⟩, ⟨1322, "DU/2002/1204"⟩, ⟨1323, "DU/2002/1204"⟩, ⟨1325, "DU/2002/1204"⟩, ⟨1327, "DU/2002/1204"⟩, ⟨1328, "DU/2002/1204"⟩, ⟨1329, "DU/2002/1204"⟩, ⟨1330, "DU/2002/1204"⟩, ⟨1331, "DU/2002/1204"⟩, ⟨1419, "DU/2018/646"⟩, ⟨1420, "DU/2018/646"⟩, ⟨1422, "DU/1960/168"⟩, ⟨1424, "DU/1960/168"⟩, ⟨1425, "DU/2014/1195"⟩, ⟨1430, "DU/1960/168"⟩, ⟨1433, "DU/1966/151"⟩, ⟨1434, "DU/1960/168"⟩, ⟨1440, "DU/2004/1546"⟩, ⟨1445, "DU/1994/591"⟩, ⟨1446, "DU/1994/591"⟩, ⟨1454, "DU/1994/591"⟩, ⟨1471, "DU/1994/591"⟩, ⟨1473, "DU/1994/591"⟩, ⟨1476, "DU/1994/591"⟩, ⟨1477, "DU/1994/591"⟩, ⟨1480, "DU/1994/591"⟩, ⟨1514, "DU/2000/1252"⟩, ⟨1562, "DU/1997/553"⟩, ⟨1562, "DU/1999/930"⟩, ⟨1619, "DU/2002/1204"⟩, ⟨1644, "DU/2012/855"⟩, ⟨1715, "DU/2015/1348"⟩, ⟨1716, "DU/1964/296"⟩, ⟨1732, "DU/1997/555"⟩, ⟨1733, "DU/1997/553"⟩, ⟨1757, "DU/2015/1348"⟩, ⟨1758, "DU/1966/151"⟩, ⟨1832, "DU/1960/168"⟩, ⟨1835, "DU/1960/168"⟩, ⟨1838, "DU/2015/1348"⟩, ⟨1839, "DU/1966/151"⟩, ⟨1840, "DU/1960/168"⟩, ⟨1847, "DU/1960/168"⟩, ⟨1879, "DU/2015/1348"⟩, ⟨1886, "DU/2006/1119"⟩, ⟨1892, "DU/1960/168"⟩, ⟨1956, "DU/1960/168"⟩, ⟨1957, "DU/1960/168"⟩, ⟨1970, "DU/1966/151"⟩, ⟨1972, "DU/1997/926"⟩, ⟨1975, "DU/1997/926"⟩, ⟨1976, "DU/1960/168"⟩, ⟨1997, "DU/2018/646"⟩, ⟨2139, "DU/2024/1863"⟩, ⟨2259, "DU/2024/619"⟩, ⟨2362, "DU/1994/591"⟩, ⟨2363, "DU/2004/1546"⟩, ⟨2364, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2135, "DU/2009/649"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1089

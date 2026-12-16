import PlLaw.Ext

/-! DU/2002/676: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_676
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | "DU/2026/815" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1997/679"⟩, ⟨18, "DU/1997/553"⟩, ⟨18, "DU/2007/590"⟩, ⟨21, "DU/2024/1221"⟩, ⟨49, "DU/2006/709"⟩, ⟨50, "DU/2006/709"⟩, ⟨59, "DU/2020/2320"⟩, ⟨135, "DU/1998/1016"⟩, ⟨182, "DU/1997/553"⟩, ⟨282, "DU/2013/628"⟩, ⟨286, "DU/2013/628"⟩, ⟨287, "DU/2013/628"⟩, ⟨289, "DU/2013/628"⟩, ⟨290, "DU/2013/628"⟩, ⟨294, "DU/2013/628"⟩, ⟨298, "DU/1999/930"⟩, ⟨327, "DU/2018/646"⟩, ⟨356, "DU/2024/1221"⟩, ⟨357, "DU/2012/1529"⟩, ⟨358, "DU/2002/1204"⟩, ⟨381, "DU/2024/1221"⟩, ⟨382, "DU/2024/1221"⟩, ⟨403, "DU/2007/590"⟩, ⟨418, "DU/2007/590"⟩, ⟨430, "DU/1964/93"⟩, ⟨479, "DU/2019/125"⟩, ⟨490, "DU/2000/1099"⟩, ⟨492, "DU/2005/1538"⟩, ⟨494, "DU/2011/1175"⟩, ⟨495, "DU/2004/1546"⟩, ⟨515, "DU/1964/93"⟩, ⟨519, "DU/2019/53"⟩, ⟨526, "DU/2019/53"⟩, ⟨546, "DU/1981/101"⟩, ⟨551, "DU/1993/34"⟩, ⟨552, "DU/1984/24"⟩, ⟨680, "DU/1974/141"⟩, ⟨696, "DU/2014/616"⟩, ⟨700, "DU/1974/141"⟩, ⟨705, "DU/1974/141"⟩, ⟨923, "DU/1997/679"⟩, ⟨945, "DU/2011/1203"⟩, ⟨1008, "DU/1998/887"⟩, ⟨1011, "DU/1998/1118"⟩, ⟨1017, "DU/1974/141"⟩, ⟨1121, "DU/1960/168"⟩, ⟨1205, "DU/1964/93"⟩, ⟨1205, "DU/2001/733"⟩, ⟨1245, "DU/1997/553"⟩, ⟨1252, "DU/1997/776"⟩, ⟨1257, "DU/2001/733"⟩, ⟨1258, "DU/1966/151"⟩, ⟨1308, "DU/2021/2333"⟩, ⟨1359, "DU/1994/214"⟩, ⟨1389, "DU/2021/2333"⟩, ⟨1390, "DU/2021/2333"⟩, ⟨1391, "DU/2021/2333"⟩, ⟨1392, "DU/2021/2333"⟩, ⟨1397, "DU/2021/2333"⟩, ⟨1398, "DU/2021/2333"⟩, ⟨1402, "DU/2021/2333"⟩, ⟨1403, "DU/2021/2333"⟩, ⟨1404, "DU/2021/2333"⟩, ⟨1405, "DU/2021/2333"⟩, ⟨1454, "DU/1998/1118"⟩, ⟨1457, "DU/1974/141"⟩, ⟨1458, "DU/1974/141"⟩, ⟨1460, "DU/1974/141"⟩, ⟨1461, "DU/1974/141"⟩, ⟨1462, "DU/1974/141"⟩, ⟨1464, "DU/1974/141"⟩, ⟨1465, "DU/1974/141"⟩, ⟨1466, "DU/1974/141"⟩, ⟨1473, "DU/1999/636"⟩, ⟨1478, "DU/2011/235"⟩, ⟨1501, "DU/1999/636"⟩, ⟨1626, "DU/1993/34"⟩, ⟨1631, "DU/1993/34"⟩, ⟨1636, "DU/1993/34"⟩, ⟨1673, "DU/2026/815"⟩, ⟨1688, "DU/2026/26"⟩, ⟨1690, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1671, "DU/1990/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_676

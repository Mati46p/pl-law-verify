import PlLaw.Ext

/-! DU/2011/696: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_696
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/628" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1188" => .obowiazujacy
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2025/1192" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2004/2135"⟩, ⟨12, "DU/2001/1381"⟩, ⟨13, "DU/2004/2135"⟩, ⟨19, "DU/2004/2135"⟩, ⟨21, "DU/2001/1381"⟩, ⟨23, "DU/2018/649"⟩, ⟨29, "DU/2001/1381"⟩, ⟨31, "DU/2001/1381"⟩, ⟨32, "DU/2004/2135"⟩, ⟨35, "DU/2004/2135"⟩, ⟨36, "DU/2018/646"⟩, ⟨37, "DU/2004/2135"⟩, ⟨38, "DU/2011/657"⟩, ⟨39, "DU/2018/649"⟩, ⟨40, "DU/2006/1225"⟩, ⟨41, "DU/2004/2135"⟩, ⟨42, "DU/2004/2135"⟩, ⟨43, "DU/2004/2135"⟩, ⟨45, "DU/2004/2135"⟩, ⟨47, "DU/2004/2135"⟩, ⟨48, "DU/2004/2135"⟩, ⟨51, "DU/2001/1381"⟩, ⟨55, "DU/2004/2135"⟩, ⟨98, "DU/2005/1485"⟩, ⟨100, "DU/2002/1679"⟩, ⟨116, "DU/2001/1381"⟩, ⟨121, "DU/2001/1381"⟩, ⟨127, "DU/2001/1381"⟩, ⟨131, "DU/2001/1381"⟩, ⟨132, "DU/2001/1381"⟩, ⟨142, "DU/2001/1381"⟩, ⟨142, "DU/2006/1225"⟩, ⟨146, "DU/2001/1381"⟩, ⟨148, "DU/2006/1225"⟩, ⟨169, "DU/2001/1381"⟩, ⟨207, "DU/2000/1188"⟩, ⟨257, "DU/1960/168"⟩, ⟨262, "DU/2002/1679"⟩, ⟨264, "DU/2002/1679"⟩, ⟨347, "DU/2011/657"⟩, ⟨363, "DU/2000/1188"⟩, ⟨374, "DU/1997/553"⟩, ⟨408, "DU/2001/1381"⟩, ⟨415, "DU/2001/1381"⟩, ⟨417, "DU/1960/168"⟩, ⟨423, "DU/1997/553"⟩, ⟨456, "DU/2004/535"⟩, ⟨622, "DU/2011/657"⟩, ⟨628, "DU/1993/211"⟩, ⟨632, "DU/1960/168"⟩, ⟨633, "DU/1960/168"⟩, ⟨634, "DU/1960/168"⟩, ⟨641, "DU/2001/1381"⟩, ⟨651, "DU/2000/1188"⟩, ⟨659, "DU/2004/2702"⟩, ⟨683, "DU/2001/1381"⟩, ⟨685, "DU/2001/1381"⟩, ⟨687, "DU/2001/1381"⟩, ⟨688, "DU/2001/1381"⟩, ⟨696, "DU/2001/1381"⟩, ⟨706, "DU/1998/1118"⟩, ⟨707, "DU/1998/1118"⟩, ⟨710, "DU/1993/211"⟩, ⟨758, "DU/1993/211"⟩, ⟨765, "DU/1993/211"⟩, ⟨807, "DU/2011/657"⟩, ⟨814, "DU/2001/1381"⟩, ⟨906, "DU/2011/657"⟩, ⟨921, "DU/2009/417"⟩, ⟨923, "DU/1960/168"⟩, ⟨944, "DU/2001/1381"⟩, ⟨956, "DU/2001/1381"⟩, ⟨965, "DU/2001/1381"⟩, ⟨966, "DU/2001/1381"⟩, ⟨1022, "DU/2001/1381"⟩, ⟨1022, "DU/2005/1485"⟩, ⟨1036, "DU/1997/628"⟩, ⟨1046, "DU/2001/1381"⟩, ⟨1051, "DU/2001/1381"⟩, ⟨1121, "DU/2001/1381"⟩, ⟨1222, "DU/1997/553"⟩, ⟨1226, "DU/2011/1039"⟩, ⟨1227, "DU/2011/1039"⟩, ⟨1233, "DU/2011/1039"⟩, ⟨1240, "DU/2011/1039"⟩, ⟨1297, "DU/1966/151"⟩, ⟨1317, "DU/1997/553"⟩, ⟨1319, "DU/2001/1381"⟩, ⟨1353, "DU/2001/1381"⟩, ⟨1394, "DU/2001/1381"⟩, ⟨1394, "DU/2006/1225"⟩, ⟨1399, "DU/2010/1116"⟩, ⟨1405, "DU/2025/1192"⟩, ⟨1406, "DU/2025/1192"⟩, ⟨1415, "DU/2004/2135"⟩, ⟨1417, "DU/2001/1381"⟩, ⟨1418, "DU/1997/152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1416, "DU/2001/1050"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_696

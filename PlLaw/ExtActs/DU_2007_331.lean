import PlLaw.Ext

/-! DU/2007/331: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_331
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2017/1132" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2025/794" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2018/646"⟩, ⟨15, "DU/2018/646"⟩, ⟨17, "DU/2018/646"⟩, ⟨46, "DU/1964/93"⟩, ⟨48, "DU/2010/44"⟩, ⟨53, "DU/1994/591"⟩, ⟨54, "DU/1993/211"⟩, ⟨183, "DU/2001/1198"⟩, ⟨204, "DU/1964/93"⟩, ⟨267, "DU/2006/1592"⟩, ⟨292, "DU/1964/93"⟩, ⟨301, "DU/1997/679"⟩, ⟨324, "DU/2016/1823"⟩, ⟨326, "DU/2019/2019"⟩, ⟨326, "DU/2016/1920"⟩, ⟨367, "DU/2010/44"⟩, ⟨393, "DU/2008/1458"⟩, ⟨403, "DU/2001/1148"⟩, ⟨405, "DU/1964/296"⟩, ⟨434, "DU/2010/44"⟩, ⟨441, "DU/2015/1348"⟩, ⟨442, "DU/2015/1513"⟩, ⟨465, "DU/2010/44"⟩, ⟨481, "DU/2010/44"⟩, ⟨497, "DU/2010/44"⟩, ⟨498, "DU/2003/873"⟩, ⟨508, "DU/2003/535"⟩, ⟨522, "DU/2003/535"⟩, ⟨542, "DU/1960/168"⟩, ⟨551, "DU/2010/44"⟩, ⟨561, "DU/2010/44"⟩, ⟨578, "DU/1960/168"⟩, ⟨633, "DU/2018/1668"⟩, ⟨640, "DU/1964/296"⟩, ⟨679, "DU/2001/1198"⟩, ⟨697, "DU/2017/1132"⟩, ⟨699, "DU/2006/1119"⟩, ⟨738, "DU/1960/168"⟩, ⟨740, "DU/1960/168"⟩, ⟨741, "DU/1964/296"⟩, ⟨752, "DU/1960/168"⟩, ⟨775, "DU/1960/168"⟩, ⟨797, "DU/2017/1132"⟩, ⟨811, "DU/1997/555"⟩, ⟨813, "DU/1960/168"⟩, ⟨871, "DU/2000/1037"⟩, ⟨884, "DU/2010/44"⟩, ⟨894, "DU/1960/168"⟩, ⟨903, "DU/2010/44"⟩, ⟨905, "DU/1960/168"⟩, ⟨912, "DU/1960/168"⟩, ⟨933, "DU/1964/93"⟩, ⟨964, "DU/2002/1069"⟩, ⟨1027, "DU/2018/646"⟩, ⟨1028, "DU/1997/555"⟩, ⟨1070, "DU/2018/646"⟩, ⟨1071, "DU/1997/555"⟩, ⟨1094, "DU/1964/93"⟩, ⟨1131, "DU/2006/1119"⟩, ⟨1136, "DU/1964/93"⟩, ⟨1219, "DU/2006/1119"⟩, ⟨1228, "DU/1997/926"⟩, ⟨1327, "DU/1997/553"⟩, ⟨1328, "DU/1997/553"⟩, ⟨1329, "DU/1997/555"⟩, ⟨1344, "DU/1960/168"⟩, ⟨1345, "DU/1960/168"⟩, ⟨1434, "DU/1966/151"⟩, ⟨1442, "DU/2001/1148"⟩, ⟨1464, "DU/2025/794"⟩, ⟨1467, "DU/2025/794"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1443, "DU/2000/1319"⟩, ⟨1445, "DU/2000/1319"⟩, ⟨1446, "DU/2000/1319"⟩, ⟨1447, "DU/2000/1319"⟩, ⟨1449, "DU/2000/1319"⟩, ⟨1459, "DU/2000/1319"⟩, ⟨1460, "DU/2000/1319"⟩, ⟨1461, "DU/2000/1319"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_331

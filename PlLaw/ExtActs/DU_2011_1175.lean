import PlLaw.Ext

/-! DU/2011/1175: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1175
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/1109" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨45, "DU/1994/591"⟩, ⟨46, "DU/1994/591"⟩, ⟨55, "DU/2011/715"⟩, ⟨73, "DU/2018/646"⟩, ⟨89, "DU/2001/1351"⟩, ⟨127, "DU/1997/939"⟩, ⟨145, "DU/2012/855"⟩, ⟨152, "DU/2008/1109"⟩, ⟨166, "DU/1997/938"⟩, ⟨177, "DU/2010/1427"⟩, ⟨187, "DU/2010/1427"⟩, ⟨200, "DU/2003/873"⟩, ⟨212, "DU/2006/1119"⟩, ⟨247, "DU/1964/93"⟩, ⟨290, "DU/2018/723"⟩, ⟨322, "DU/2020/374"⟩, ⟨468, "DU/1960/168"⟩, ⟨476, "DU/2012/1529"⟩, ⟨481, "DU/2015/1348"⟩, ⟨484, "DU/2016/1823"⟩, ⟨738, "DU/2004/535"⟩, ⟨870, "DU/1997/926"⟩, ⟨874, "DU/1998/1118"⟩, ⟨876, "DU/1998/887"⟩, ⟨912, "DU/2009/504"⟩, ⟨940, "DU/1997/553"⟩, ⟨1049, "DU/1964/93"⟩, ⟨1118, "DU/1997/938"⟩, ⟨1291, "DU/2000/1037"⟩, ⟨1297, "DU/2000/1037"⟩, ⟨1338, "DU/2002/1178"⟩, ⟨1437, "DU/2000/1037"⟩, ⟨1446, "DU/1960/168"⟩, ⟨1536, "DU/2018/646"⟩, ⟨1542, "DU/2018/646"⟩, ⟨1586, "DU/1960/168"⟩, ⟨1620, "DU/1966/151"⟩, ⟨1638, "DU/2018/646"⟩, ⟨1647, "DU/2018/646"⟩, ⟨1657, "DU/2011/1175"⟩, ⟨1695, "DU/2018/646"⟩, ⟨1703, "DU/2018/646"⟩, ⟨1724, "DU/2011/1175"⟩, ⟨1801, "DU/2018/646"⟩, ⟨1813, "DU/2018/646"⟩, ⟨1816, "DU/2011/1175"⟩, ⟨1967, "DU/2000/1037"⟩, ⟨1973, "DU/2000/1037"⟩, ⟨2011, "DU/2002/1178"⟩, ⟨2058, "DU/1960/168"⟩, ⟨2233, "DU/1999/999"⟩, ⟨2518, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨870, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1175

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
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2025/1069" => .obowiazujacy
  | "DU/2026/340" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2026/340"⟩, ⟨43, "DU/1994/591"⟩, ⟨44, "DU/1994/591"⟩, ⟨53, "DU/2011/715"⟩, ⟨71, "DU/2018/646"⟩, ⟨88, "DU/2001/1351"⟩, ⟨126, "DU/1997/939"⟩, ⟨144, "DU/2012/855"⟩, ⟨151, "DU/2008/1109"⟩, ⟨165, "DU/1997/938"⟩, ⟨177, "DU/2010/1427"⟩, ⟨187, "DU/2010/1427"⟩, ⟨200, "DU/2003/873"⟩, ⟨212, "DU/2006/1119"⟩, ⟨254, "DU/1964/93"⟩, ⟨297, "DU/2018/723"⟩, ⟨329, "DU/2020/374"⟩, ⟨483, "DU/1960/168"⟩, ⟨491, "DU/2012/1529"⟩, ⟨496, "DU/2015/1348"⟩, ⟨499, "DU/2016/1823"⟩, ⟨747, "DU/2004/535"⟩, ⟨873, "DU/1997/926"⟩, ⟨877, "DU/1998/1118"⟩, ⟨879, "DU/1998/887"⟩, ⟨915, "DU/2009/504"⟩, ⟨943, "DU/1997/553"⟩, ⟨1049, "DU/1964/93"⟩, ⟨1118, "DU/1997/938"⟩, ⟨1290, "DU/2000/1037"⟩, ⟨1296, "DU/2000/1037"⟩, ⟨1337, "DU/2002/1178"⟩, ⟨1435, "DU/2000/1037"⟩, ⟨1444, "DU/1960/168"⟩, ⟨1534, "DU/2018/646"⟩, ⟨1540, "DU/2018/646"⟩, ⟨1584, "DU/1960/168"⟩, ⟨1618, "DU/1966/151"⟩, ⟨1637, "DU/2018/646"⟩, ⟨1646, "DU/2018/646"⟩, ⟨1656, "DU/2011/1175"⟩, ⟨1695, "DU/2018/646"⟩, ⟨1703, "DU/2018/646"⟩, ⟨1724, "DU/2011/1175"⟩, ⟨1803, "DU/2018/646"⟩, ⟨1815, "DU/2018/646"⟩, ⟨1818, "DU/2011/1175"⟩, ⟨1975, "DU/2000/1037"⟩, ⟨1981, "DU/2000/1037"⟩, ⟨2019, "DU/2002/1178"⟩, ⟨2065, "DU/1960/168"⟩, ⟨2241, "DU/1999/999"⟩, ⟨2514, "DU/1997/939"⟩, ⟨2539, "DU/2025/1069"⟩, ⟨2542, "DU/2026/340"⟩, ⟨2572, "DU/2023/1723"⟩, ⟨2575, "DU/2006/1119"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨873, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1175

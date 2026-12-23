import PlLaw.Ext

/-! DU/2001/1070: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1070
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/137" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/2011/1243"⟩, ⟨33, "DU/2009/1240"⟩, ⟨68, "DU/1964/296"⟩, ⟨70, "DU/1964/296"⟩, ⟨71, "DU/1964/296"⟩, ⟨74, "DU/1964/296"⟩, ⟨75, "DU/1964/296"⟩, ⟨76, "DU/1964/296"⟩, ⟨77, "DU/1964/296"⟩, ⟨206, "DU/2009/157"⟩, ⟨304, "DU/2009/1240"⟩, ⟨325, "DU/2018/1668"⟩, ⟨329, "DU/2005/114"⟩, ⟨352, "DU/1998/1125"⟩, ⟨542, "DU/1964/296"⟩, ⟨543, "DU/1997/555"⟩, ⟨595, "DU/1982/124"⟩, ⟨595, "DU/1982/145"⟩, ⟨631, "DU/1997/740"⟩, ⟨692, "DU/2016/1579"⟩, ⟨694, "DU/2006/1592"⟩, ⟨717, "DU/2006/1592"⟩, ⟨718, "DU/2006/1592"⟩, ⟨737, "DU/1983/173"⟩, ⟨751, "DU/2018/5"⟩, ⟨764, "DU/1982/124"⟩, ⟨916, "DU/1974/141"⟩, ⟨979, "DU/1971/114"⟩, ⟨979, "DU/2001/1148"⟩, ⟨989, "DU/1997/555"⟩, ⟨1005, "DU/2010/1228"⟩, ⟨1028, "DU/2005/1538"⟩, ⟨1038, "DU/2010/1228"⟩, ⟨1039, "DU/2001/1198"⟩, ⟨1051, "DU/2001/1198"⟩, ⟨1067, "DU/1998/1118"⟩, ⟨1083, "DU/1998/887"⟩, ⟨1084, "DU/2016/177"⟩, ⟨1124, "DU/1999/636"⟩, ⟨1125, "DU/1999/636"⟩, ⟨1126, "DU/1999/636"⟩, ⟨1129, "DU/2011/235"⟩, ⟨1132, "DU/1999/636"⟩, ⟨1133, "DU/1999/636"⟩, ⟨1141, "DU/2002/1673"⟩, ⟨1155, "DU/1964/296"⟩, ⟨1215, "DU/1974/141"⟩, ⟨1255, "DU/2009/157"⟩, ⟨1345, "DU/1971/114"⟩, ⟨1345, "DU/2001/1148"⟩, ⟨1367, "DU/1997/753"⟩, ⟨1367, "DU/2002/1269"⟩, ⟨1367, "DU/2018/5"⟩, ⟨1562, "DU/1974/141"⟩, ⟨1637, "DU/1974/141"⟩, ⟨1652, "DU/1974/141"⟩, ⟨1709, "DU/1998/1125"⟩, ⟨1756, "DU/1964/296"⟩, ⟨1764, "DU/1960/168"⟩, ⟨1765, "DU/1960/168"⟩, ⟨1773, "DU/1964/296"⟩, ⟨1788, "DU/1964/296"⟩, ⟨1831, "DU/2017/2217"⟩, ⟨1861, "DU/1960/168"⟩, ⟨1904, "DU/1998/887"⟩, ⟨1905, "DU/1994/214"⟩, ⟨1922, "DU/2005/565"⟩, ⟨1926, "DU/2005/565"⟩, ⟨1938, "DU/2019/125"⟩, ⟨1939, "DU/2019/125"⟩, ⟨1942, "DU/2019/125"⟩, ⟨1945, "DU/2019/125"⟩, ⟨1946, "DU/2019/125"⟩, ⟨1947, "DU/2019/125"⟩, ⟨1982, "DU/2009/1240"⟩, ⟨2003, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨695, "DU/1997/443"⟩, ⟨2078, "DU/1985/137"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1070

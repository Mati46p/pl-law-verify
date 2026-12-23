import PlLaw.Ext

/-! DU/1997/776: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_776
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/201" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/1454" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/1556" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2025/620"⟩, ⟨7, "DU/2003/873"⟩, ⟨8, "DU/1998/1118"⟩, ⟨17, "DU/1974/141"⟩, ⟨64, "DU/2010/1427"⟩, ⟨64, "DU/2019/1696"⟩, ⟨67, "DU/1998/1118"⟩, ⟨103, "DU/2019/1818"⟩, ⟨104, "DU/2019/1818"⟩, ⟨114, "DU/1997/602"⟩, ⟨168, "DU/1994/214"⟩, ⟨183, "DU/2026/1556"⟩, ⟨187, "DU/2016/1579"⟩, ⟨221, "DU/1960/168"⟩, ⟨284, "DU/2023/1234"⟩, ⟨367, "DU/1997/602"⟩, ⟨373, "DU/1997/602"⟩, ⟨377, "DU/2003/2255"⟩, ⟨378, "DU/2007/1378"⟩, ⟨381, "DU/2014/1863"⟩, ⟨388, "DU/2023/1429"⟩, ⟨393, "DU/2026/1556"⟩, ⟨394, "DU/2010/1427"⟩, ⟨433, "DU/2022/1812"⟩, ⟨542, "DU/2025/620"⟩, ⟨585, "DU/1974/141"⟩, ⟨629, "DU/1997/602"⟩, ⟨669, "DU/2019/1696"⟩, ⟨699, "DU/2016/1454"⟩, ⟨709, "DU/1997/926"⟩, ⟨715, "DU/1974/141"⟩, ⟨720, "DU/1998/887"⟩, ⟨726, "DU/1998/887"⟩, ⟨727, "DU/1991/24"⟩, ⟨728, "DU/1991/24"⟩, ⟨819, "DU/1974/141"⟩, ⟨833, "DU/2009/1240"⟩, ⟨883, "DU/2004/535"⟩, ⟨948, "DU/1982/210"⟩, ⟨1024, "DU/2004/535"⟩, ⟨1036, "DU/2016/1947"⟩, ⟨1057, "DU/1991/350"⟩, ⟨1088, "DU/2026/1556"⟩, ⟨1099, "DU/1994/414"⟩, ⟨1125, "DU/1994/388"⟩, ⟨1125, "DU/2019/1696"⟩, ⟨1147, "DU/2003/873"⟩, ⟨1213, "DU/2015/1240"⟩, ⟨1231, "DU/1974/141"⟩, ⟨1263, "DU/1974/141"⟩, ⟨1273, "DU/2009/1240"⟩, ⟨1274, "DU/1994/591"⟩, ⟨1275, "DU/1960/168"⟩, ⟨1307, "DU/2011/1243"⟩, ⟨1324, "DU/2021/255"⟩, ⟨1341, "DU/2018/2192"⟩, ⟨1351, "DU/1991/350"⟩, ⟨1392, "DU/2012/1529"⟩, ⟨1442, "DU/1974/141"⟩, ⟨1494, "DU/2001/1198"⟩, ⟨1499, "DU/1964/93"⟩, ⟨1511, "DU/1964/93"⟩, ⟨1526, "DU/2001/1148"⟩, ⟨1546, "DU/1960/168"⟩, ⟨1546, "DU/1964/93"⟩, ⟨1547, "DU/1960/168"⟩, ⟨1612, "DU/2003/873"⟩, ⟨1612, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1454, "DU/2000/550"⟩, ⟨1614, "DU/1991/201"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_776

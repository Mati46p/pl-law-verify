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
  | "DU/2004/1206" => .obowiazujacy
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
  | "DU/2018/730" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2025/1746" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2025/620"⟩, ⟨8, "DU/2003/873"⟩, ⟨9, "DU/1998/1118"⟩, ⟨18, "DU/1974/141"⟩, ⟨66, "DU/2010/1427"⟩, ⟨66, "DU/2019/1696"⟩, ⟨68, "DU/1998/887"⟩, ⟨69, "DU/1998/1118"⟩, ⟨105, "DU/2019/1818"⟩, ⟨106, "DU/2019/1818"⟩, ⟨116, "DU/1997/602"⟩, ⟨171, "DU/1994/214"⟩, ⟨189, "DU/2016/1579"⟩, ⟨224, "DU/1960/168"⟩, ⟨288, "DU/2023/1234"⟩, ⟨370, "DU/1997/602"⟩, ⟨376, "DU/1997/602"⟩, ⟨380, "DU/2003/2255"⟩, ⟨381, "DU/2007/1378"⟩, ⟨384, "DU/2014/1863"⟩, ⟨391, "DU/2023/1429"⟩, ⟨396, "DU/2010/1427"⟩, ⟨435, "DU/2022/1812"⟩, ⟨546, "DU/2025/620"⟩, ⟨590, "DU/1974/141"⟩, ⟨634, "DU/1997/602"⟩, ⟨676, "DU/2019/1696"⟩, ⟨701, "DU/2016/1454"⟩, ⟨713, "DU/1997/926"⟩, ⟨719, "DU/1974/141"⟩, ⟨724, "DU/1998/887"⟩, ⟨731, "DU/1998/887"⟩, ⟨732, "DU/1991/24"⟩, ⟨733, "DU/1991/24"⟩, ⟨825, "DU/1974/141"⟩, ⟨840, "DU/2009/1240"⟩, ⟨893, "DU/2004/535"⟩, ⟨959, "DU/1982/210"⟩, ⟨1034, "DU/2004/535"⟩, ⟨1046, "DU/2016/1947"⟩, ⟨1068, "DU/1991/350"⟩, ⟨1109, "DU/1994/414"⟩, ⟨1135, "DU/1994/388"⟩, ⟨1135, "DU/2019/1696"⟩, ⟨1157, "DU/2003/873"⟩, ⟨1223, "DU/2015/1240"⟩, ⟨1241, "DU/1974/141"⟩, ⟨1273, "DU/1974/141"⟩, ⟨1283, "DU/2009/1240"⟩, ⟨1284, "DU/1994/591"⟩, ⟨1285, "DU/1960/168"⟩, ⟨1316, "DU/2011/1243"⟩, ⟨1332, "DU/2021/255"⟩, ⟨1348, "DU/2018/2192"⟩, ⟨1358, "DU/1991/350"⟩, ⟨1400, "DU/2012/1529"⟩, ⟨1451, "DU/1974/141"⟩, ⟨1503, "DU/2001/1198"⟩, ⟨1508, "DU/1964/93"⟩, ⟨1520, "DU/1964/93"⟩, ⟨1536, "DU/2001/1148"⟩, ⟨1556, "DU/1960/168"⟩, ⟨1556, "DU/1964/93"⟩, ⟨1557, "DU/1960/168"⟩, ⟨1622, "DU/2003/873"⟩, ⟨1622, "DU/2009/1240"⟩, ⟨1632, "DU/2026/26"⟩, ⟨1634, "DU/2018/730"⟩, ⟨1635, "DU/2023/1429"⟩, ⟨1637, "DU/2025/1665"⟩, ⟨1649, "DU/2025/1746"⟩, ⟨1654, "DU/2004/1206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1463, "DU/2000/550"⟩, ⟨1624, "DU/1991/201"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_776

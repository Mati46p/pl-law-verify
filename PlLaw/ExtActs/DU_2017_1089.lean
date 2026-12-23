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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1994/591"⟩, ⟨12, "DU/1994/591"⟩, ⟨15, "DU/1994/591"⟩, ⟨16, "DU/1994/591"⟩, ⟨21, "DU/1994/591"⟩, ⟨24, "DU/1997/939"⟩, ⟨25, "DU/2015/1844"⟩, ⟨26, "DU/2011/1175"⟩, ⟨27, "DU/1997/934"⟩, ⟨28, "DU/2004/1546"⟩, ⟨30, "DU/2005/1538"⟩, ⟨31, "DU/2012/855"⟩, ⟨32, "DU/2000/1252"⟩, ⟨50, "DU/1994/591"⟩, ⟨217, "DU/2018/1668"⟩, ⟨221, "DU/2002/1204"⟩, ⟨271, "DU/1994/591"⟩, ⟨272, "DU/1994/591"⟩, ⟨273, "DU/1994/591"⟩, ⟨400, "DU/1960/168"⟩, ⟨449, "DU/2002/1204"⟩, ⟨454, "DU/2002/1204"⟩, ⟨460, "DU/2002/1204"⟩, ⟨462, "DU/2002/1204"⟩, ⟨554, "DU/2002/1204"⟩, ⟨636, "DU/1966/151"⟩, ⟨638, "DU/1997/926"⟩, ⟨641, "DU/1997/926"⟩, ⟨642, "DU/1960/168"⟩, ⟨745, "DU/1960/168"⟩, ⟨746, "DU/1960/168"⟩, ⟨764, "DU/1960/168"⟩, ⟨765, "DU/1960/168"⟩, ⟨875, "DU/2005/1538"⟩, ⟨883, "DU/2005/1538"⟩, ⟨884, "DU/2005/1538"⟩, ⟨929, "DU/1997/926"⟩, ⟨991, "DU/2005/1539"⟩, ⟨996, "DU/1994/591"⟩, ⟨1010, "DU/1997/934"⟩, ⟨1019, "DU/1994/591"⟩, ⟨1034, "DU/1994/591"⟩, ⟨1036, "DU/1994/591"⟩, ⟨1092, "DU/1960/168"⟩, ⟨1154, "DU/1974/141"⟩, ⟨1162, "DU/2006/1592"⟩, ⟨1169, "DU/2006/1592"⟩, ⟨1171, "DU/2018/1668"⟩, ⟨1181, "DU/2006/1592"⟩, ⟨1204, "DU/2016/2259"⟩, ⟨1224, "DU/2006/1592"⟩, ⟨1229, "DU/2002/1204"⟩, ⟨1266, "DU/2005/1538"⟩, ⟨1288, "DU/2009/1240"⟩, ⟨1325, "DU/1960/168"⟩, ⟨1331, "DU/1960/168"⟩, ⟨1332, "DU/1960/168"⟩, ⟨1336, "DU/1960/168"⟩, ⟨1337, "DU/1960/168"⟩, ⟨1345, "DU/2005/1538"⟩, ⟨1444, "DU/1960/168"⟩, ⟨1451, "DU/2002/1204"⟩, ⟨1455, "DU/2018/646"⟩, ⟨1456, "DU/2018/646"⟩, ⟨1461, "DU/2018/646"⟩, ⟨1468, "DU/2002/1204"⟩, ⟨1472, "DU/2002/1204"⟩, ⟨1473, "DU/2002/1204"⟩, ⟨1474, "DU/2002/1204"⟩, ⟨1475, "DU/2002/1204"⟩, ⟨1476, "DU/2002/1204"⟩, ⟨1478, "DU/2002/1204"⟩, ⟨1480, "DU/2002/1204"⟩, ⟨1481, "DU/2002/1204"⟩, ⟨1482, "DU/2002/1204"⟩, ⟨1483, "DU/2002/1204"⟩, ⟨1484, "DU/2002/1204"⟩, ⟨1573, "DU/2018/646"⟩, ⟨1574, "DU/2018/646"⟩, ⟨1576, "DU/1960/168"⟩, ⟨1578, "DU/1960/168"⟩, ⟨1579, "DU/2014/1195"⟩, ⟨1583, "DU/1960/168"⟩, ⟨1586, "DU/1966/151"⟩, ⟨1587, "DU/1960/168"⟩, ⟨1594, "DU/2004/1546"⟩, ⟨1600, "DU/1994/591"⟩, ⟨1608, "DU/1994/591"⟩, ⟨1632, "DU/1994/591"⟩, ⟨1635, "DU/1994/591"⟩, ⟨1643, "DU/1994/591"⟩, ⟨1646, "DU/1994/591"⟩, ⟨1649, "DU/1994/591"⟩, ⟨1715, "DU/1997/553"⟩, ⟨1715, "DU/1999/930"⟩, ⟨1772, "DU/2002/1204"⟩, ⟨1797, "DU/2012/855"⟩, ⟨1873, "DU/2015/1348"⟩, ⟨1874, "DU/1964/296"⟩, ⟨1890, "DU/1997/555"⟩, ⟨1916, "DU/2015/1348"⟩, ⟨1917, "DU/1966/151"⟩, ⟨2014, "DU/1960/168"⟩, ⟨2017, "DU/1960/168"⟩, ⟨2020, "DU/2015/1348"⟩, ⟨2021, "DU/1966/151"⟩, ⟨2022, "DU/1960/168"⟩, ⟨2029, "DU/1960/168"⟩, ⟨2062, "DU/2015/1348"⟩, ⟨2069, "DU/2006/1119"⟩, ⟨2075, "DU/1960/168"⟩, ⟨2156, "DU/1960/168"⟩, ⟨2157, "DU/1960/168"⟩, ⟨2172, "DU/1966/151"⟩, ⟨2174, "DU/1997/926"⟩, ⟨2177, "DU/1997/926"⟩, ⟨2178, "DU/1960/168"⟩, ⟨2205, "DU/2018/646"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2400, "DU/2009/649"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1089

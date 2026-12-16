import PlLaw.Ext

/-! DU/1966/151: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1966_151
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/282" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1537" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1666" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1130" => .obowiazujacy
  | "DU/2023/1369" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/1302" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2013/1289"⟩, ⟨14, "DU/2007/331"⟩, ⟨37, "DU/2018/1629"⟩, ⟨71, "DU/1995/702"⟩, ⟨72, "DU/2018/1629"⟩, ⟨77, "DU/1997/926"⟩, ⟨78, "DU/2009/1240"⟩, ⟨105, "DU/1997/484"⟩, ⟨105, "DU/2009/308"⟩, ⟨108, "DU/1997/926"⟩, ⟨108, "DU/1994/627"⟩, ⟨108, "DU/2009/1540"⟩, ⟨108, "DU/1996/622"⟩, ⟨108, "DU/2001/627"⟩, ⟨108, "DU/1991/350"⟩, ⟨108, "DU/1982/230"⟩, ⟨108, "DU/2015/1916"⟩, ⟨108, "DU/2015/1348"⟩, ⟨108, "DU/2023/1130"⟩, ⟨108, "DU/1997/348"⟩, ⟨111, "DU/2004/535"⟩, ⟨122, "DU/1982/230"⟩, ⟨123, "DU/2015/1916"⟩, ⟨124, "DU/1982/230"⟩, ⟨125, "DU/2015/1348"⟩, ⟨127, "DU/2023/1130"⟩, ⟨128, "DU/1997/348"⟩, ⟨129, "DU/2024/1221"⟩, ⟨131, "DU/1982/230"⟩, ⟨131, "DU/2023/1130"⟩, ⟨131, "DU/2024/1221"⟩, ⟨134, "DU/2004/535"⟩, ⟨153, "DU/1997/926"⟩, ⟨154, "DU/1997/926"⟩, ⟨197, "DU/1997/939"⟩, ⟨198, "DU/2012/855"⟩, ⟨206, "DU/2009/1240"⟩, ⟨210, "DU/2023/1369"⟩, ⟨211, "DU/2009/1240"⟩, ⟨249, "DU/2025/620"⟩, ⟨257, "DU/2016/1860"⟩, ⟨257, "DU/2022/1"⟩, ⟨257, "DU/2022/1692"⟩, ⟨257, "DU/2022/1967"⟩, ⟨257, "DU/2022/2127"⟩, ⟨257, "DU/2022/2687"⟩, ⟨257, "DU/2024/859"⟩, ⟨257, "DU/2023/1429"⟩, ⟨257, "DU/2024/858"⟩, ⟨257, "DU/2025/1302"⟩, ⟨258, "DU/2011/887"⟩, ⟨259, "DU/2001/734"⟩, ⟨259, "DU/1997/348"⟩, ⟨260, "DU/2021/1666"⟩, ⟨262, "DU/1964/296"⟩, ⟨278, "DU/2004/535"⟩, ⟨286, "DU/1960/168"⟩, ⟨287, "DU/1960/168"⟩, ⟨288, "DU/1960/168"⟩, ⟨298, "DU/2020/2320"⟩, ⟨299, "DU/2020/2320"⟩, ⟨300, "DU/2012/1529"⟩, ⟨304, "DU/1960/168"⟩, ⟨407, "DU/2016/1947"⟩, ⟨430, "DU/1997/939"⟩, ⟨431, "DU/2010/530"⟩, ⟨449, "DU/1960/168"⟩, ⟨450, "DU/1997/926"⟩, ⟨507, "DU/2012/1529"⟩, ⟨579, "DU/1964/296"⟩, ⟨599, "DU/1964/296"⟩, ⟨622, "DU/2016/868"⟩, ⟨650, "DU/2004/535"⟩, ⟨724, "DU/2018/1629"⟩, ⟨835, "DU/1960/168"⟩, ⟨861, "DU/1964/296"⟩, ⟨956, "DU/2010/530"⟩, ⟨966, "DU/2018/1629"⟩, ⟨973, "DU/1960/168"⟩, ⟨1013, "DU/1960/168"⟩, ⟨1050, "DU/2018/770"⟩, ⟨1108, "DU/1997/926"⟩, ⟨1173, "DU/1960/168"⟩, ⟨1201, "DU/2016/1947"⟩, ⟨1239, "DU/2009/1240"⟩, ⟨1244, "DU/1960/168"⟩, ⟨1304, "DU/1997/939"⟩, ⟨1371, "DU/2012/1529"⟩, ⟨1371, "DU/2011/1175"⟩, ⟨1373, "DU/2011/1175"⟩, ⟨1374, "DU/2011/1175"⟩, ⟨1410, "DU/1997/939"⟩, ⟨1416, "DU/2004/871"⟩, ⟨1418, "DU/1964/296"⟩, ⟨1441, "DU/1964/93"⟩, ⟨1503, "DU/2016/1860"⟩, ⟨1503, "DU/2022/1692"⟩, ⟨1503, "DU/2022/1967"⟩, ⟨1503, "DU/2024/859"⟩, ⟨1503, "DU/2022/2687"⟩, ⟨1503, "DU/2024/858"⟩, ⟨1504, "DU/2011/887"⟩, ⟨1505, "DU/2023/1429"⟩, ⟨1517, "DU/1997/926"⟩, ⟨1518, "DU/1997/926"⟩, ⟨1519, "DU/1997/939"⟩, ⟨1540, "DU/2012/1529"⟩, ⟨1541, "DU/2012/1529"⟩, ⟨1542, "DU/2012/1529"⟩, ⟨1569, "DU/2012/1529"⟩, ⟨1590, "DU/2005/1538"⟩, ⟨1611, "DU/2005/1538"⟩, ⟨1628, "DU/1936/282"⟩, ⟨1691, "DU/2016/1947"⟩, ⟨1695, "DU/2016/1947"⟩, ⟨1725, "DU/2012/1529"⟩, ⟨1931, "DU/2006/1537"⟩, ⟨1987, "DU/1964/296"⟩, ⟨2187, "DU/1964/296"⟩, ⟨2238, "DU/2021/1177"⟩, ⟨2239, "DU/2021/1177"⟩, ⟨2240, "DU/2021/1177"⟩, ⟨2241, "DU/2021/1177"⟩, ⟨2382, "DU/2004/622"⟩, ⟨2404, "DU/1997/926"⟩, ⟨2484, "DU/2009/1240"⟩, ⟨2497, "DU/1960/168"⟩, ⟨2537, "DU/1964/93"⟩, ⟨2539, "DU/1964/93"⟩, ⟨2541, "DU/1964/93"⟩, ⟨2543, "DU/1964/93"⟩, ⟨2544, "DU/1964/93"⟩, ⟨2590, "DU/2025/620"⟩, ⟨2591, "DU/1998/1118"⟩, ⟨2592, "DU/2025/1302"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1966_151

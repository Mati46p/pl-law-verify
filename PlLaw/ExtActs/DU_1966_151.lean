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
def okRefs : List ExtRef := [⟨7, "DU/2013/1289"⟩, ⟨14, "DU/2007/331"⟩, ⟨36, "DU/2018/1629"⟩, ⟨70, "DU/1995/702"⟩, ⟨71, "DU/2018/1629"⟩, ⟨76, "DU/1997/926"⟩, ⟨77, "DU/2009/1240"⟩, ⟨104, "DU/1997/484"⟩, ⟨104, "DU/2009/308"⟩, ⟨107, "DU/1997/926"⟩, ⟨107, "DU/1994/627"⟩, ⟨107, "DU/2009/1540"⟩, ⟨107, "DU/1996/622"⟩, ⟨107, "DU/2001/627"⟩, ⟨107, "DU/1991/350"⟩, ⟨107, "DU/1982/230"⟩, ⟨107, "DU/2015/1916"⟩, ⟨107, "DU/2015/1348"⟩, ⟨107, "DU/2023/1130"⟩, ⟨107, "DU/1997/348"⟩, ⟨110, "DU/2004/535"⟩, ⟨121, "DU/1982/230"⟩, ⟨122, "DU/2015/1916"⟩, ⟨123, "DU/1982/230"⟩, ⟨124, "DU/2015/1348"⟩, ⟨126, "DU/2023/1130"⟩, ⟨127, "DU/1997/348"⟩, ⟨128, "DU/2024/1221"⟩, ⟨130, "DU/1982/230"⟩, ⟨130, "DU/2023/1130"⟩, ⟨130, "DU/2024/1221"⟩, ⟨133, "DU/2004/535"⟩, ⟨151, "DU/1997/926"⟩, ⟨152, "DU/1997/926"⟩, ⟨195, "DU/1997/939"⟩, ⟨196, "DU/2012/855"⟩, ⟨204, "DU/2009/1240"⟩, ⟨208, "DU/2023/1369"⟩, ⟨209, "DU/2009/1240"⟩, ⟨248, "DU/2025/620"⟩, ⟨257, "DU/2016/1860"⟩, ⟨257, "DU/2022/1"⟩, ⟨257, "DU/2022/1692"⟩, ⟨257, "DU/2022/1967"⟩, ⟨257, "DU/2022/2127"⟩, ⟨257, "DU/2022/2687"⟩, ⟨257, "DU/2024/859"⟩, ⟨257, "DU/2023/1429"⟩, ⟨257, "DU/2024/858"⟩, ⟨257, "DU/2025/1302"⟩, ⟨258, "DU/2011/887"⟩, ⟨259, "DU/2001/734"⟩, ⟨259, "DU/1997/348"⟩, ⟨260, "DU/2021/1666"⟩, ⟨262, "DU/1964/296"⟩, ⟨278, "DU/2004/535"⟩, ⟨286, "DU/1960/168"⟩, ⟨287, "DU/1960/168"⟩, ⟨288, "DU/1960/168"⟩, ⟨298, "DU/2020/2320"⟩, ⟨299, "DU/2020/2320"⟩, ⟨300, "DU/2012/1529"⟩, ⟨303, "DU/1960/168"⟩, ⟨407, "DU/2016/1947"⟩, ⟨429, "DU/1997/939"⟩, ⟨430, "DU/2010/530"⟩, ⟨447, "DU/1960/168"⟩, ⟨448, "DU/1997/926"⟩, ⟨505, "DU/2012/1529"⟩, ⟨576, "DU/1964/296"⟩, ⟨596, "DU/1964/296"⟩, ⟨619, "DU/2016/868"⟩, ⟨648, "DU/2004/535"⟩, ⟨721, "DU/2018/1629"⟩, ⟨831, "DU/1960/168"⟩, ⟨857, "DU/1964/296"⟩, ⟨952, "DU/2010/530"⟩, ⟨962, "DU/2018/1629"⟩, ⟨969, "DU/1960/168"⟩, ⟨1009, "DU/1960/168"⟩, ⟨1042, "DU/2018/770"⟩, ⟨1100, "DU/1997/926"⟩, ⟨1164, "DU/1960/168"⟩, ⟨1191, "DU/2016/1947"⟩, ⟨1229, "DU/2009/1240"⟩, ⟨1236, "DU/1960/168"⟩, ⟨1296, "DU/1997/939"⟩, ⟨1384, "DU/2012/1529"⟩, ⟨1384, "DU/2011/1175"⟩, ⟨1386, "DU/2011/1175"⟩, ⟨1387, "DU/2011/1175"⟩, ⟨1422, "DU/1997/939"⟩, ⟨1428, "DU/2004/871"⟩, ⟨1430, "DU/1964/296"⟩, ⟨1453, "DU/1964/93"⟩, ⟨1516, "DU/2016/1860"⟩, ⟨1516, "DU/2022/1692"⟩, ⟨1516, "DU/2022/1967"⟩, ⟨1516, "DU/2024/859"⟩, ⟨1516, "DU/2022/2687"⟩, ⟨1516, "DU/2024/858"⟩, ⟨1517, "DU/2011/887"⟩, ⟨1518, "DU/2023/1429"⟩, ⟨1530, "DU/1997/926"⟩, ⟨1531, "DU/1997/926"⟩, ⟨1532, "DU/1997/939"⟩, ⟨1553, "DU/2012/1529"⟩, ⟨1554, "DU/2012/1529"⟩, ⟨1555, "DU/2012/1529"⟩, ⟨1582, "DU/2012/1529"⟩, ⟨1603, "DU/2005/1538"⟩, ⟨1624, "DU/2005/1538"⟩, ⟨1641, "DU/1936/282"⟩, ⟨1703, "DU/2016/1947"⟩, ⟨1707, "DU/2016/1947"⟩, ⟨1737, "DU/2012/1529"⟩, ⟨2011, "DU/2006/1537"⟩, ⟨2066, "DU/1964/296"⟩, ⟨2283, "DU/1964/296"⟩, ⟨2334, "DU/2021/1177"⟩, ⟨2335, "DU/2021/1177"⟩, ⟨2336, "DU/2021/1177"⟩, ⟨2476, "DU/2004/622"⟩, ⟨2498, "DU/1997/926"⟩, ⟨2577, "DU/2009/1240"⟩, ⟨2590, "DU/1960/168"⟩, ⟨2630, "DU/1964/93"⟩, ⟨2632, "DU/1964/93"⟩, ⟨2634, "DU/1964/93"⟩, ⟨2636, "DU/1964/93"⟩, ⟨2637, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1966_151

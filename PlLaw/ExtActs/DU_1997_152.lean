import PlLaw.Ext

/-! DU/1997/152: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_152
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/458" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2017/1473" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2011/654"⟩, ⟨10, "DU/2004/2135"⟩, ⟨11, "DU/2004/2135"⟩, ⟨24, "DU/2006/1043"⟩, ⟨25, "DU/2013/1650"⟩, ⟨28, "DU/2013/1650"⟩, ⟨30, "DU/2013/1650"⟩, ⟨32, "DU/2013/1650"⟩, ⟨33, "DU/2013/1650"⟩, ⟨35, "DU/2011/657"⟩, ⟨62, "DU/2018/1668"⟩, ⟨63, "DU/2009/419"⟩, ⟨67, "DU/2022/655"⟩, ⟨70, "DU/2009/1708"⟩, ⟨176, "DU/1997/152"⟩, ⟨181, "DU/1974/141"⟩, ⟨198, "DU/2002/1679"⟩, ⟨217, "DU/1960/168"⟩, ⟨239, "DU/1960/168"⟩, ⟨265, "DU/1974/141"⟩, ⟨273, "DU/2001/1198"⟩, ⟨288, "DU/1960/168"⟩, ⟨298, "DU/1960/168"⟩, ⟨299, "DU/1983/173"⟩, ⟨356, "DU/2009/1708"⟩, ⟨357, "DU/1974/141"⟩, ⟨359, "DU/2009/1708"⟩, ⟨363, "DU/2008/1570"⟩, ⟨369, "DU/2009/1708"⟩, ⟨392, "DU/2009/1708"⟩, ⟨405, "DU/2009/1708"⟩, ⟨432, "DU/2010/1131"⟩, ⟨437, "DU/2019/53"⟩, ⟨441, "DU/2023/1234"⟩, ⟨442, "DU/2023/1234"⟩, ⟨443, "DU/2023/1234"⟩, ⟨445, "DU/2019/53"⟩, ⟨449, "DU/2009/1708"⟩, ⟨465, "DU/2018/1668"⟩, ⟨473, "DU/2013/1650"⟩, ⟨495, "DU/2011/654"⟩, ⟨496, "DU/2011/654"⟩, ⟨499, "DU/2009/1708"⟩, ⟨553, "DU/1960/168"⟩, ⟨568, "DU/1960/168"⟩, ⟨594, "DU/1974/141"⟩, ⟨618, "DU/1960/168"⟩, ⟨639, "DU/1960/168"⟩, ⟨640, "DU/1983/173"⟩, ⟨680, "DU/1999/636"⟩, ⟨681, "DU/1974/141"⟩, ⟨686, "DU/2022/655"⟩, ⟨687, "DU/1974/141"⟩, ⟨757, "DU/2018/1668"⟩, ⟨758, "DU/2011/654"⟩, ⟨765, "DU/2011/654"⟩, ⟨826, "DU/2017/1473"⟩, ⟨923, "DU/2008/1570"⟩, ⟨929, "DU/2008/1570"⟩, ⟨933, "DU/2011/654"⟩, ⟨949, "DU/2011/654"⟩, ⟨1039, "DU/1960/168"⟩, ⟨1040, "DU/1960/168"⟩, ⟨1086, "DU/2018/1668"⟩, ⟨1087, "DU/2018/1668"⟩, ⟨1088, "DU/2018/1668"⟩, ⟨1168, "DU/2011/654"⟩, ⟨1209, "DU/2002/1679"⟩, ⟨1211, "DU/2002/1679"⟩, ⟨1211, "DU/2022/655"⟩, ⟨1224, "DU/2011/654"⟩, ⟨1234, "DU/1974/141"⟩, ⟨1237, "DU/2011/654"⟩, ⟨1244, "DU/2011/654"⟩, ⟨1246, "DU/2011/654"⟩, ⟨1261, "DU/1974/141"⟩, ⟨1266, "DU/1974/141"⟩, ⟨1268, "DU/2011/657"⟩, ⟨1295, "DU/2018/1668"⟩, ⟨1321, "DU/2011/654"⟩, ⟨1327, "DU/2009/1240"⟩, ⟨1329, "DU/1960/168"⟩, ⟨1337, "DU/2017/1473"⟩, ⟨1338, "DU/2002/1679"⟩, ⟨1356, "DU/1999/636"⟩, ⟨1358, "DU/1974/141"⟩, ⟨1365, "DU/1974/141"⟩, ⟨1427, "DU/2008/1570"⟩, ⟨1503, "DU/1960/168"⟩, ⟨1530, "DU/1995/439"⟩, ⟨1563, "DU/2005/565"⟩, ⟨1579, "DU/1960/168"⟩, ⟨1590, "DU/1960/168"⟩, ⟨1593, "DU/1960/168"⟩, ⟨1618, "DU/1960/168"⟩, ⟨1619, "DU/1960/168"⟩, ⟨1621, "DU/1960/168"⟩, ⟨1669, "DU/1960/168"⟩, ⟨1679, "DU/1960/168"⟩, ⟨1696, "DU/1974/141"⟩, ⟨1700, "DU/1960/168"⟩, ⟨1707, "DU/1983/173"⟩, ⟨1742, "DU/2010/618"⟩, ⟨1745, "DU/2015/1916"⟩, ⟨1795, "DU/2010/618"⟩, ⟨1799, "DU/2009/1708"⟩, ⟨1803, "DU/2009/1708"⟩, ⟨1834, "DU/2018/646"⟩, ⟨1903, "DU/1960/168"⟩, ⟨1982, "DU/2011/654"⟩, ⟨1985, "DU/2011/654"⟩, ⟨2078, "DU/1974/141"⟩, ⟨2154, "DU/1964/59"⟩, ⟨2155, "DU/1964/59"⟩, ⟨2215, "DU/1974/141"⟩, ⟨2216, "DU/1983/173"⟩, ⟨2244, "DU/2023/605"⟩, ⟨2252, "DU/2009/417"⟩, ⟨2254, "DU/2009/417"⟩, ⟨2286, "DU/2009/417"⟩, ⟨2304, "DU/2009/417"⟩, ⟨2305, "DU/2009/417"⟩, ⟨2306, "DU/2009/417"⟩, ⟨2306, "DU/1964/296"⟩, ⟨2307, "DU/1964/296"⟩, ⟨2318, "DU/2009/417"⟩, ⟨2327, "DU/2011/657"⟩, ⟨2328, "DU/2011/654"⟩, ⟨2329, "DU/2009/417"⟩, ⟨2330, "DU/2011/657"⟩, ⟨2332, "DU/2011/657"⟩, ⟨2333, "DU/2011/657"⟩, ⟨2337, "DU/2001/1381"⟩, ⟨2363, "DU/2001/1381"⟩, ⟨2364, "DU/2004/2135"⟩, ⟨2364, "DU/2001/1381"⟩, ⟨2365, "DU/2011/696"⟩, ⟨2365, "DU/2001/1381"⟩, ⟨2366, "DU/2011/657"⟩, ⟨2367, "DU/2011/657"⟩, ⟨2367, "DU/2011/696"⟩, ⟨2368, "DU/2011/696"⟩, ⟨2370, "DU/2011/696"⟩, ⟨2428, "DU/1960/168"⟩, ⟨2443, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2462, "DU/1950/458"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_152

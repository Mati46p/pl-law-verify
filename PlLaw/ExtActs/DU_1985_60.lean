import PlLaw.Ext

/-! DU/1985/60: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_60
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/90" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1994/414"⟩, ⟨17, "DU/1994/414"⟩, ⟨39, "DU/1994/414"⟩, ⟨40, "DU/1994/414"⟩, ⟨53, "DU/1997/602"⟩, ⟨53, "DU/2004/880"⟩, ⟨55, "DU/1997/602"⟩, ⟨57, "DU/1991/351"⟩, ⟨57, "DU/2006/1410"⟩, ⟨62, "DU/1997/602"⟩, ⟨83, "DU/2016/542"⟩, ⟨86, "DU/2011/1175"⟩, ⟨91, "DU/1997/602"⟩, ⟨160, "DU/1997/602"⟩, ⟨162, "DU/1997/602"⟩, ⟨163, "DU/1997/602"⟩, ⟨170, "DU/2018/317"⟩, ⟨172, "DU/1997/602"⟩, ⟨173, "DU/1997/602"⟩, ⟨177, "DU/2018/317"⟩, ⟨184, "DU/1997/602"⟩, ⟨194, "DU/2018/317"⟩, ⟨208, "DU/2009/100"⟩, ⟨209, "DU/2007/136"⟩, ⟨210, "DU/2016/1920"⟩, ⟨221, "DU/2002/1679"⟩, ⟨229, "DU/2018/317"⟩, ⟨236, "DU/1983/173"⟩, ⟨275, "DU/2007/136"⟩, ⟨310, "DU/2002/1679"⟩, ⟨337, "DU/1994/627"⟩, ⟨339, "DU/1994/627"⟩, ⟨365, "DU/2019/2019"⟩, ⟨368, "DU/2016/1947"⟩, ⟨379, "DU/1994/627"⟩, ⟨390, "DU/2016/1947"⟩, ⟨395, "DU/1994/627"⟩, ⟨419, "DU/1997/602"⟩, ⟨420, "DU/1997/602"⟩, ⟨453, "DU/1997/602"⟩, ⟨455, "DU/1997/602"⟩, ⟨515, "DU/1997/484"⟩, ⟨518, "DU/1997/926"⟩, ⟨535, "DU/2017/708"⟩, ⟨541, "DU/2010/618"⟩, ⟨543, "DU/2010/618"⟩, ⟨636, "DU/1997/602"⟩, ⟨637, "DU/1997/602"⟩, ⟨639, "DU/1966/151"⟩, ⟨648, "DU/1997/602"⟩, ⟨650, "DU/1997/602"⟩, ⟨651, "DU/1997/602"⟩, ⟨671, "DU/1997/602"⟩, ⟨704, "DU/1966/151"⟩, ⟨706, "DU/1983/173"⟩, ⟨712, "DU/2024/1221"⟩, ⟨712, "DU/2019/125"⟩, ⟨728, "DU/2012/1529"⟩, ⟨729, "DU/1960/168"⟩, ⟨746, "DU/1997/602"⟩, ⟨747, "DU/1997/602"⟩, ⟨752, "DU/1966/151"⟩, ⟨763, "DU/2001/1148"⟩, ⟨773, "DU/1971/114"⟩, ⟨773, "DU/1997/602"⟩, ⟨778, "DU/1997/741"⟩, ⟨783, "DU/1994/627"⟩, ⟨784, "DU/1994/627"⟩, ⟨809, "DU/2024/1221"⟩, ⟨845, "DU/2018/646"⟩, ⟨908, "DU/2024/1221"⟩, ⟨908, "DU/2019/125"⟩, ⟨914, "DU/2018/646"⟩, ⟨928, "DU/1997/484"⟩, ⟨944, "DU/2024/1221"⟩, ⟨944, "DU/2019/125"⟩, ⟨958, "DU/2014/827"⟩, ⟨1031, "DU/1994/627"⟩, ⟨1076, "DU/2016/542"⟩, ⟨1077, "DU/2016/542"⟩, ⟨1078, "DU/2016/542"⟩, ⟨1079, "DU/2016/542"⟩, ⟨1080, "DU/2016/542"⟩, ⟨1081, "DU/2016/542"⟩, ⟨1082, "DU/2016/542"⟩, ⟨1088, "DU/2024/1221"⟩, ⟨1089, "DU/2016/542"⟩, ⟨1096, "DU/2016/542"⟩, ⟨1106, "DU/1994/627"⟩, ⟨1141, "DU/2016/542"⟩, ⟨1142, "DU/2016/542"⟩, ⟨1144, "DU/2016/542"⟩, ⟨1146, "DU/2016/542"⟩, ⟨1149, "DU/2016/542"⟩, ⟨1171, "DU/1994/591"⟩, ⟨1202, "DU/1964/296"⟩, ⟨1219, "DU/1964/296"⟩, ⟨1242, "DU/1994/414"⟩, ⟨1271, "DU/2007/136"⟩, ⟨1306, "DU/1964/93"⟩, ⟨1335, "DU/2007/136"⟩, ⟨1336, "DU/2022/655"⟩, ⟨1366, "DU/2003/721"⟩, ⟨1368, "DU/1990/461"⟩, ⟨1370, "DU/1997/602"⟩, ⟨1399, "DU/1990/462"⟩, ⟨1399, "DU/1990/461"⟩, ⟨1400, "DU/2016/1947"⟩, ⟨1401, "DU/2001/1371"⟩, ⟨1444, "DU/1997/741"⟩, ⟨1498, "DU/1994/414"⟩, ⟨1534, "DU/2008/1227"⟩, ⟨1653, "DU/2018/1668"⟩, ⟨1653, "DU/2010/618"⟩, ⟨1695, "DU/1994/414"⟩, ⟨1698, "DU/1994/414"⟩, ⟨1699, "DU/1994/414"⟩, ⟨1703, "DU/1960/168"⟩, ⟨1706, "DU/2011/981"⟩, ⟨1754, "DU/2024/1221"⟩, ⟨1759, "DU/2010/675"⟩, ⟨1763, "DU/2009/1240"⟩, ⟨1763, "DU/2024/1221"⟩, ⟨1769, "DU/2010/675"⟩, ⟨1780, "DU/1994/414"⟩, ⟨1785, "DU/2009/1240"⟩, ⟨1797, "DU/2007/136"⟩, ⟨1806, "DU/1960/168"⟩, ⟨1821, "DU/2019/2019"⟩, ⟨1823, "DU/1960/168"⟩, ⟨1827, "DU/2011/981"⟩, ⟨1837, "DU/2010/675"⟩, ⟨1844, "DU/2004/880"⟩, ⟨1845, "DU/1991/31"⟩, ⟨1847, "DU/1960/168"⟩, ⟨1857, "DU/1990/95"⟩, ⟨1857, "DU/1998/578"⟩, ⟨1857, "DU/1998/576"⟩, ⟨1866, "DU/1960/168"⟩, ⟨1870, "DU/1960/168"⟩, ⟨1878, "DU/2007/136"⟩, ⟨1891, "DU/1994/627"⟩, ⟨1896, "DU/1966/151"⟩, ⟨1899, "DU/2011/981"⟩, ⟨1900, "DU/1960/168"⟩, ⟨1915, "DU/2004/880"⟩, ⟨1917, "DU/2011/235"⟩, ⟨1918, "DU/2017/59"⟩, ⟨1919, "DU/2017/59"⟩, ⟨1920, "DU/2011/887"⟩, ⟨1921, "DU/2003/1568"⟩, ⟨1923, "DU/2005/1399"⟩, ⟨1924, "DU/2011/981"⟩, ⟨1925, "DU/2001/627"⟩, ⟨1928, "DU/2011/654"⟩, ⟨1929, "DU/1999/412"⟩, ⟨1943, "DU/2017/1566"⟩, ⟨1954, "DU/1990/461"⟩, ⟨1970, "DU/1997/602"⟩, ⟨1981, "DU/1997/602"⟩, ⟨1985, "DU/1997/602"⟩, ⟨1990, "DU/1997/602"⟩, ⟨1999, "DU/1971/114"⟩, ⟨2008, "DU/1994/414"⟩, ⟨2020, "DU/1994/414"⟩, ⟨2041, "DU/2011/13"⟩, ⟨2052, "DU/1985/60"⟩, ⟨2057, "DU/2025/641"⟩, ⟨2060, "DU/2024/1222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2051, "DU/1962/90"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_60

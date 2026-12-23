import PlLaw.Ext

/-! DU/1990/462: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_462
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1976/121" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/310" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/266" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/769" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/669" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/894" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1688" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2013/1650"⟩, ⟨18, "DU/2013/1650"⟩, ⟨23, "DU/2012/769"⟩, ⟨23, "DU/2025/621"⟩, ⟨24, "DU/1997/554"⟩, ⟨25, "DU/1996/491"⟩, ⟨44, "DU/2002/1112"⟩, ⟨49, "DU/2018/894"⟩, ⟨50, "DU/2024/1688"⟩, ⟨53, "DU/2020/2320"⟩, ⟨59, "DU/2005/565"⟩, ⟨61, "DU/2019/125"⟩, ⟨85, "DU/1996/491"⟩, ⟨98, "DU/1996/491"⟩, ⟨115, "DU/2008/1505"⟩, ⟨127, "DU/1996/491"⟩, ⟨136, "DU/1992/450"⟩, ⟨138, "DU/2010/1228"⟩, ⟨155, "DU/2018/1668"⟩, ⟨193, "DU/2019/125"⟩, ⟨194, "DU/2010/1228"⟩, ⟨198, "DU/1998/887"⟩, ⟨229, "DU/2019/53"⟩, ⟨258, "DU/2006/1592"⟩, ⟨258, "DU/1998/1016"⟩, ⟨260, "DU/1996/491"⟩, ⟨261, "DU/1996/491"⟩, ⟨267, "DU/2005/1485"⟩, ⟨267, "DU/2005/1411"⟩, ⟨267, "DU/2003/1568"⟩, ⟨267, "DU/2016/669"⟩, ⟨267, "DU/1983/173"⟩, ⟨267, "DU/1997/24"⟩, ⟨267, "DU/1997/539"⟩, ⟨268, "DU/2013/1650"⟩, ⟨271, "DU/2012/769"⟩, ⟨272, "DU/1997/554"⟩, ⟨305, "DU/2018/646"⟩, ⟨336, "DU/2012/769"⟩, ⟨337, "DU/1997/554"⟩, ⟨365, "DU/1997/740"⟩, ⟨367, "DU/1997/740"⟩, ⟨370, "DU/2019/125"⟩, ⟨371, "DU/2019/125"⟩, ⟨377, "DU/2019/125"⟩, ⟨397, "DU/1990/179"⟩, ⟨401, "DU/1990/179"⟩, ⟨404, "DU/2024/1221"⟩, ⟨405, "DU/2012/1529"⟩, ⟨406, "DU/2002/1204"⟩, ⟨431, "DU/2024/1221"⟩, ⟨432, "DU/2024/1221"⟩, ⟨439, "DU/2012/855"⟩, ⟨440, "DU/1997/939"⟩, ⟨441, "DU/1998/887"⟩, ⟨442, "DU/2000/1099"⟩, ⟨443, "DU/2004/1546"⟩, ⟨444, "DU/2005/1538"⟩, ⟨445, "DU/2015/1844"⟩, ⟨446, "DU/1997/934"⟩, ⟨447, "DU/2005/1537"⟩, ⟨448, "DU/2011/1175"⟩, ⟨449, "DU/2022/1488"⟩, ⟨453, "DU/1995/702"⟩, ⟨454, "DU/1997/926"⟩, ⟨455, "DU/1997/939"⟩, ⟨456, "DU/1998/887"⟩, ⟨457, "DU/2000/1099"⟩, ⟨458, "DU/2004/1546"⟩, ⟨459, "DU/2005/1538"⟩, ⟨460, "DU/2015/1844"⟩, ⟨461, "DU/2011/1175"⟩, ⟨479, "DU/1964/93"⟩, ⟨525, "DU/2012/769"⟩, ⟨526, "DU/1960/168"⟩, ⟨527, "DU/2018/646"⟩, ⟨533, "DU/2002/1112"⟩, ⟨534, "DU/2008/1055"⟩, ⟨535, "DU/2013/628"⟩, ⟨536, "DU/2016/904"⟩, ⟨538, "DU/1997/602"⟩, ⟨562, "DU/2013/1650"⟩, ⟨564, "DU/2013/1650"⟩, ⟨565, "DU/2013/1650"⟩, ⟨566, "DU/2006/1043"⟩, ⟨567, "DU/2003/1176"⟩, ⟨579, "DU/1997/602"⟩, ⟨586, "DU/2008/1055"⟩, ⟨707, "DU/2002/1204"⟩, ⟨729, "DU/2013/628"⟩, ⟨729, "DU/2022/655"⟩, ⟨782, "DU/2001/1545"⟩, ⟨806, "DU/1991/131"⟩, ⟨904, "DU/2002/1112"⟩, ⟨905, "DU/2002/1112"⟩, ⟨907, "DU/2002/1112"⟩, ⟨908, "DU/2002/1112"⟩, ⟨909, "DU/2002/1112"⟩, ⟨981, "DU/2002/1112"⟩, ⟨988, "DU/2013/628"⟩, ⟨989, "DU/2013/628"⟩, ⟨990, "DU/2013/628"⟩, ⟨995, "DU/1990/461"⟩, ⟨995, "DU/2002/1112"⟩, ⟨1043, "DU/2017/59"⟩, ⟨1074, "DU/2017/59"⟩, ⟨1111, "DU/2001/1198"⟩, ⟨1138, "DU/2022/655"⟩, ⟨1204, "DU/1974/141"⟩, ⟨1209, "DU/1974/141"⟩, ⟨1224, "DU/2014/616"⟩, ⟨1317, "DU/1982/230"⟩, ⟨1397, "DU/2004/2135"⟩, ⟨1399, "DU/1990/179"⟩, ⟨1409, "DU/1996/491"⟩, ⟨1411, "DU/1996/491"⟩, ⟨1414, "DU/2021/464"⟩, ⟨1653, "DU/1996/491"⟩, ⟨1778, "DU/1991/234"⟩, ⟨1780, "DU/1991/234"⟩, ⟨1783, "DU/1991/234"⟩, ⟨1785, "DU/1991/234"⟩, ⟨1789, "DU/1998/887"⟩, ⟨1795, "DU/1998/1118"⟩, ⟨1807, "DU/1974/141"⟩, ⟨1810, "DU/1974/141"⟩, ⟨1811, "DU/1974/141"⟩, ⟨1816, "DU/1974/141"⟩, ⟨1819, "DU/1974/141"⟩, ⟨1836, "DU/1974/141"⟩, ⟨1843, "DU/2008/1570"⟩, ⟨1876, "DU/1974/141"⟩, ⟨1895, "DU/1974/141"⟩, ⟨1910, "DU/1974/141"⟩, ⟨1945, "DU/1994/214"⟩, ⟨1989, "DU/1974/141"⟩, ⟨1996, "DU/2002/1679"⟩, ⟨2043, "DU/2010/1228"⟩, ⟨2046, "DU/2019/2019"⟩, ⟨2095, "DU/1960/168"⟩, ⟨2192, "DU/1964/93"⟩, ⟨2192, "DU/2001/733"⟩, ⟨2215, "DU/1991/234"⟩, ⟨2234, "DU/1997/553"⟩, ⟨2241, "DU/1997/776"⟩, ⟨2245, "DU/2001/733"⟩, ⟨2246, "DU/1966/151"⟩, ⟨2272, "DU/1994/214"⟩, ⟨2277, "DU/1974/141"⟩, ⟨2279, "DU/1990/310"⟩, ⟨2283, "DU/1991/266"⟩, ⟨2324, "DU/2021/2333"⟩, ⟨2384, "DU/1974/141"⟩, ⟨2404, "DU/1994/214"⟩, ⟨2426, "DU/2018/1560"⟩, ⟨2427, "DU/2021/2333"⟩, ⟨2481, "DU/1998/1118"⟩, ⟨2486, "DU/1974/141"⟩, ⟨2487, "DU/1974/141"⟩, ⟨2488, "DU/1974/141"⟩, ⟨2489, "DU/1974/141"⟩, ⟨2490, "DU/1974/141"⟩, ⟨2491, "DU/1974/141"⟩, ⟨2495, "DU/2003/2255"⟩, ⟨2499, "DU/1999/636"⟩, ⟨2504, "DU/2011/235"⟩, ⟨2527, "DU/1999/636"⟩, ⟨2528, "DU/1999/636"⟩, ⟨2532, "DU/1999/636"⟩, ⟨2536, "DU/1999/636"⟩, ⟨2537, "DU/1999/636"⟩, ⟨2666, "DU/1996/491"⟩, ⟨3129, "DU/2011/1203"⟩, ⟨3168, "DU/1974/141"⟩, ⟨3232, "DU/1994/214"⟩, ⟨3257, "DU/1997/724"⟩, ⟨3281, "DU/1997/724"⟩, ⟨3283, "DU/1964/93"⟩, ⟨3295, "DU/1997/724"⟩, ⟨3314, "DU/2002/1679"⟩, ⟨3329, "DU/2022/655"⟩, ⟨3336, "DU/2004/2135"⟩, ⟨3337, "DU/2017/2217"⟩, ⟨3349, "DU/2015/1322"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3347, "DU/1976/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_462

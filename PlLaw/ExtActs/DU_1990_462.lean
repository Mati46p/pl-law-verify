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
  | "DU/2026/187" => .obowiazujacy
  | "DU/2026/50" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2013/1650"⟩, ⟨18, "DU/2013/1650"⟩, ⟨23, "DU/2012/769"⟩, ⟨23, "DU/2025/621"⟩, ⟨24, "DU/1997/554"⟩, ⟨25, "DU/1996/491"⟩, ⟨43, "DU/2002/1112"⟩, ⟨48, "DU/2018/894"⟩, ⟨48, "DU/2024/1688"⟩, ⟨51, "DU/2020/2320"⟩, ⟨57, "DU/2005/565"⟩, ⟨59, "DU/2019/125"⟩, ⟨78, "DU/1996/491"⟩, ⟨91, "DU/1996/491"⟩, ⟨108, "DU/2008/1505"⟩, ⟨120, "DU/1996/491"⟩, ⟨125, "DU/1992/450"⟩, ⟨127, "DU/2010/1228"⟩, ⟨144, "DU/2018/1668"⟩, ⟨182, "DU/2019/125"⟩, ⟨183, "DU/2010/1228"⟩, ⟨187, "DU/1998/887"⟩, ⟨218, "DU/2019/53"⟩, ⟨248, "DU/2006/1592"⟩, ⟨248, "DU/1998/1016"⟩, ⟨250, "DU/1996/491"⟩, ⟨251, "DU/1996/491"⟩, ⟨257, "DU/2005/1485"⟩, ⟨257, "DU/2005/1411"⟩, ⟨257, "DU/2003/1568"⟩, ⟨257, "DU/2016/669"⟩, ⟨257, "DU/1997/24"⟩, ⟨257, "DU/1997/539"⟩, ⟨258, "DU/2013/1650"⟩, ⟨261, "DU/2012/769"⟩, ⟨262, "DU/1997/554"⟩, ⟨296, "DU/2018/646"⟩, ⟨327, "DU/2012/769"⟩, ⟨328, "DU/1997/554"⟩, ⟨357, "DU/1997/740"⟩, ⟨359, "DU/1997/740"⟩, ⟨362, "DU/2019/125"⟩, ⟨363, "DU/2019/125"⟩, ⟨368, "DU/2019/125"⟩, ⟨387, "DU/1990/179"⟩, ⟨391, "DU/1990/179"⟩, ⟨394, "DU/2024/1221"⟩, ⟨395, "DU/2012/1529"⟩, ⟨396, "DU/2002/1204"⟩, ⟨422, "DU/2024/1221"⟩, ⟨423, "DU/2024/1221"⟩, ⟨431, "DU/2012/855"⟩, ⟨432, "DU/1997/939"⟩, ⟨433, "DU/1998/887"⟩, ⟨434, "DU/2000/1099"⟩, ⟨435, "DU/2004/1546"⟩, ⟨436, "DU/2005/1538"⟩, ⟨437, "DU/2015/1844"⟩, ⟨438, "DU/1997/934"⟩, ⟨439, "DU/2005/1537"⟩, ⟨440, "DU/2011/1175"⟩, ⟨441, "DU/2022/1488"⟩, ⟨445, "DU/1995/702"⟩, ⟨446, "DU/1997/926"⟩, ⟨447, "DU/1997/939"⟩, ⟨448, "DU/1998/887"⟩, ⟨449, "DU/2000/1099"⟩, ⟨450, "DU/2004/1546"⟩, ⟨451, "DU/2005/1538"⟩, ⟨452, "DU/2015/1844"⟩, ⟨453, "DU/2011/1175"⟩, ⟨472, "DU/1964/93"⟩, ⟨518, "DU/2012/769"⟩, ⟨519, "DU/1960/168"⟩, ⟨520, "DU/2018/646"⟩, ⟨525, "DU/1997/602"⟩, ⟨549, "DU/2013/1650"⟩, ⟨551, "DU/2013/1650"⟩, ⟨552, "DU/2013/1650"⟩, ⟨553, "DU/2006/1043"⟩, ⟨554, "DU/2003/1176"⟩, ⟨566, "DU/1997/602"⟩, ⟨573, "DU/2008/1055"⟩, ⟨697, "DU/2002/1204"⟩, ⟨720, "DU/2013/628"⟩, ⟨720, "DU/2022/655"⟩, ⟨773, "DU/2001/1545"⟩, ⟨796, "DU/1991/131"⟩, ⟨799, "DU/2013/628"⟩, ⟨800, "DU/2013/628"⟩, ⟨801, "DU/2013/628"⟩, ⟨806, "DU/1990/461"⟩, ⟨806, "DU/2002/1112"⟩, ⟨825, "DU/2017/59"⟩, ⟨856, "DU/2017/59"⟩, ⟨892, "DU/2026/187"⟩, ⟨893, "DU/2001/1198"⟩, ⟨920, "DU/2022/655"⟩, ⟨981, "DU/1974/141"⟩, ⟨1001, "DU/2014/616"⟩, ⟨1079, "DU/2026/187"⟩, ⟨1093, "DU/1982/230"⟩, ⟨1173, "DU/2004/2135"⟩, ⟨1175, "DU/1990/179"⟩, ⟨1185, "DU/1996/491"⟩, ⟨1187, "DU/1996/491"⟩, ⟨1190, "DU/2021/464"⟩, ⟨1426, "DU/1996/491"⟩, ⟨1553, "DU/1991/234"⟩, ⟨1555, "DU/1991/234"⟩, ⟨1558, "DU/1991/234"⟩, ⟨1560, "DU/1991/234"⟩, ⟨1564, "DU/1998/887"⟩, ⟨1570, "DU/1998/1118"⟩, ⟨1582, "DU/1974/141"⟩, ⟨1585, "DU/1974/141"⟩, ⟨1586, "DU/1974/141"⟩, ⟨1591, "DU/1974/141"⟩, ⟨1594, "DU/1974/141"⟩, ⟨1613, "DU/1974/141"⟩, ⟨1620, "DU/2008/1570"⟩, ⟨1655, "DU/1974/141"⟩, ⟨1671, "DU/1974/141"⟩, ⟨1686, "DU/1974/141"⟩, ⟨1722, "DU/1994/214"⟩, ⟨1765, "DU/1974/141"⟩, ⟨1772, "DU/2002/1679"⟩, ⟨1814, "DU/2010/1228"⟩, ⟨1817, "DU/2019/2019"⟩, ⟨1867, "DU/1960/168"⟩, ⟨1967, "DU/2001/733"⟩, ⟨1967, "DU/1964/93"⟩, ⟨1990, "DU/1991/234"⟩, ⟨2009, "DU/1997/553"⟩, ⟨2016, "DU/1997/776"⟩, ⟨2021, "DU/2001/733"⟩, ⟨2022, "DU/1966/151"⟩, ⟨2049, "DU/1994/214"⟩, ⟨2054, "DU/1974/141"⟩, ⟨2056, "DU/1990/310"⟩, ⟨2060, "DU/1991/266"⟩, ⟨2101, "DU/2021/2333"⟩, ⟨2161, "DU/1974/141"⟩, ⟨2181, "DU/1994/214"⟩, ⟨2204, "DU/2018/1560"⟩, ⟨2205, "DU/2021/2333"⟩, ⟨2259, "DU/1998/1118"⟩, ⟨2264, "DU/1974/141"⟩, ⟨2265, "DU/1974/141"⟩, ⟨2266, "DU/1974/141"⟩, ⟨2267, "DU/1974/141"⟩, ⟨2268, "DU/1974/141"⟩, ⟨2269, "DU/1974/141"⟩, ⟨2273, "DU/2003/2255"⟩, ⟨2277, "DU/1999/636"⟩, ⟨2282, "DU/2011/235"⟩, ⟨2306, "DU/1999/636"⟩, ⟨2307, "DU/1999/636"⟩, ⟨2311, "DU/1999/636"⟩, ⟨2315, "DU/1999/636"⟩, ⟨2316, "DU/1999/636"⟩, ⟨2446, "DU/1996/491"⟩, ⟨2907, "DU/2011/1203"⟩, ⟨2947, "DU/1974/141"⟩, ⟨3003, "DU/1994/214"⟩, ⟨3028, "DU/1997/724"⟩, ⟨3052, "DU/1997/724"⟩, ⟨3054, "DU/1964/93"⟩, ⟨3066, "DU/1997/724"⟩, ⟨3086, "DU/2002/1679"⟩, ⟨3101, "DU/2022/655"⟩, ⟨3108, "DU/2004/2135"⟩, ⟨3109, "DU/2017/2217"⟩, ⟨3122, "DU/2015/1322"⟩, ⟨3127, "DU/2024/1688"⟩, ⟨3138, "DU/2026/50"⟩, ⟨3141, "DU/2026/187"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3120, "DU/1976/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_462

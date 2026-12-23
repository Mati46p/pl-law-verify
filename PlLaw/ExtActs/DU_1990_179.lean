import PlLaw.Ext

/-! DU/1990/179: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_179
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/181" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/669" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2016/904"⟩, ⟨22, "DU/2020/2320"⟩, ⟨41, "DU/2018/1668"⟩, ⟨68, "DU/1996/491"⟩, ⟨81, "DU/2016/904"⟩, ⟨82, "DU/2016/904"⟩, ⟨97, "DU/2019/1214"⟩, ⟨99, "DU/2018/1668"⟩, ⟨136, "DU/1998/578"⟩, ⟨137, "DU/1998/578"⟩, ⟨155, "DU/1996/491"⟩, ⟨166, "DU/1996/491"⟩, ⟨171, "DU/1992/450"⟩, ⟨173, "DU/2010/1228"⟩, ⟨283, "DU/2019/125"⟩, ⟨284, "DU/2010/1228"⟩, ⟨286, "DU/1997/602"⟩, ⟨308, "DU/2014/24"⟩, ⟨355, "DU/2005/1493"⟩, ⟨360, "DU/1997/776"⟩, ⟨372, "DU/2001/1353"⟩, ⟨380, "DU/2005/1493"⟩, ⟨398, "DU/1964/296"⟩, ⟨421, "DU/1964/296"⟩, ⟨428, "DU/2001/1353"⟩, ⟨441, "DU/1964/93"⟩, ⟨444, "DU/1997/724"⟩, ⟨465, "DU/1964/296"⟩, ⟨469, "DU/1964/296"⟩, ⟨554, "DU/2001/1545"⟩, ⟨558, "DU/2005/1485"⟩, ⟨560, "DU/2013/628"⟩, ⟨561, "DU/2013/628"⟩, ⟨562, "DU/2013/628"⟩, ⟨563, "DU/2013/628"⟩, ⟨575, "DU/2002/1204"⟩, ⟨597, "DU/2002/1112"⟩, ⟨598, "DU/2008/1055"⟩, ⟨599, "DU/2013/628"⟩, ⟨600, "DU/2016/904"⟩, ⟨606, "DU/2010/857"⟩, ⟨607, "DU/2005/1538"⟩, ⟨607, "DU/2005/1539"⟩, ⟨610, "DU/2003/1568"⟩, ⟨610, "DU/1983/173"⟩, ⟨610, "DU/1997/24"⟩, ⟨610, "DU/1997/539"⟩, ⟨610, "DU/2017/1086"⟩, ⟨614, "DU/1997/554"⟩, ⟨615, "DU/2005/1411"⟩, ⟨644, "DU/2018/646"⟩, ⟨698, "DU/2019/125"⟩, ⟨699, "DU/2019/125"⟩, ⟨702, "DU/2019/125"⟩, ⟨714, "DU/2019/125"⟩, ⟨730, "DU/2019/125"⟩, ⟨743, "DU/2019/125"⟩, ⟨746, "DU/2012/855"⟩, ⟨747, "DU/1997/939"⟩, ⟨748, "DU/1998/887"⟩, ⟨749, "DU/2000/1099"⟩, ⟨750, "DU/2004/1546"⟩, ⟨751, "DU/2005/1538"⟩, ⟨752, "DU/2015/1844"⟩, ⟨753, "DU/1997/934"⟩, ⟨754, "DU/2005/1537"⟩, ⟨755, "DU/2011/1175"⟩, ⟨756, "DU/2022/1488"⟩, ⟨760, "DU/1995/702"⟩, ⟨761, "DU/1997/926"⟩, ⟨762, "DU/1997/939"⟩, ⟨763, "DU/1998/887"⟩, ⟨764, "DU/2000/1099"⟩, ⟨765, "DU/2004/1546"⟩, ⟨766, "DU/2005/1538"⟩, ⟨767, "DU/2015/1844"⟩, ⟨768, "DU/2011/1175"⟩, ⟨785, "DU/1964/93"⟩, ⟨799, "DU/2019/53"⟩, ⟨824, "DU/2006/1592"⟩, ⟨824, "DU/1998/1016"⟩, ⟨826, "DU/1996/491"⟩, ⟨827, "DU/1996/491"⟩, ⟨830, "DU/2024/1221"⟩, ⟨831, "DU/2012/1529"⟩, ⟨832, "DU/2002/1204"⟩, ⟨858, "DU/2024/1221"⟩, ⟨859, "DU/2024/1221"⟩, ⟨870, "DU/2013/1635"⟩, ⟨875, "DU/1971/114"⟩, ⟨899, "DU/2019/125"⟩, ⟨914, "DU/1998/1118"⟩, ⟨928, "DU/2013/1635"⟩, ⟨937, "DU/2019/125"⟩, ⟨942, "DU/2014/24"⟩, ⟨943, "DU/2016/904"⟩, ⟨966, "DU/2014/24"⟩, ⟨967, "DU/2016/904"⟩, ⟨976, "DU/2019/125"⟩, ⟨1000, "DU/2014/24"⟩, ⟨1001, "DU/2016/904"⟩, ⟨1004, "DU/2013/1650"⟩, ⟨1004, "DU/2006/1043"⟩, ⟨1057, "DU/1997/555"⟩, ⟨1059, "DU/2019/125"⟩, ⟨1083, "DU/2019/125"⟩, ⟨1140, "DU/2017/59"⟩, ⟨1177, "DU/2017/59"⟩, ⟨1279, "DU/2001/1198"⟩, ⟨1359, "DU/2022/655"⟩, ⟨1368, "DU/2022/655"⟩, ⟨1398, "DU/1974/141"⟩, ⟨1403, "DU/1974/141"⟩, ⟨1418, "DU/2014/616"⟩, ⟨1472, "DU/2002/1679"⟩, ⟨1491, "DU/2017/59"⟩, ⟨1584, "DU/1996/491"⟩, ⟨1607, "DU/1996/491"⟩, ⟨1850, "DU/1996/491"⟩, ⟨1958, "DU/1982/230"⟩, ⟨2022, "DU/2019/2019"⟩, ⟨2048, "DU/1991/234"⟩, ⟨2050, "DU/1991/234"⟩, ⟨2053, "DU/1991/234"⟩, ⟨2055, "DU/1991/234"⟩, ⟨2059, "DU/1998/887"⟩, ⟨2065, "DU/1998/1118"⟩, ⟨2083, "DU/1974/141"⟩, ⟨2084, "DU/1974/141"⟩, ⟨2085, "DU/1974/141"⟩, ⟨2087, "DU/1974/141"⟩, ⟨2088, "DU/1974/141"⟩, ⟨2096, "DU/1974/141"⟩, ⟨2100, "DU/1974/141"⟩, ⟨2118, "DU/1974/141"⟩, ⟨2138, "DU/2008/1570"⟩, ⟨2170, "DU/1974/141"⟩, ⟨2189, "DU/1974/141"⟩, ⟨2221, "DU/1974/141"⟩, ⟨2281, "DU/1960/168"⟩, ⟨2388, "DU/1964/93"⟩, ⟨2388, "DU/2001/733"⟩, ⟨2410, "DU/1991/234"⟩, ⟨2428, "DU/1997/553"⟩, ⟨2435, "DU/1997/776"⟩, ⟨2439, "DU/2001/733"⟩, ⟨2440, "DU/1966/151"⟩, ⟨2494, "DU/2021/2333"⟩, ⟨2518, "DU/1974/141"⟩, ⟨2519, "DU/1974/141"⟩, ⟨2520, "DU/1999/636"⟩, ⟨2603, "DU/1998/1118"⟩, ⟨2611, "DU/1994/214"⟩, ⟨2633, "DU/2018/1560"⟩, ⟨2634, "DU/2021/2333"⟩, ⟨2661, "DU/1974/141"⟩, ⟨2662, "DU/1974/141"⟩, ⟨2663, "DU/1974/141"⟩, ⟨2664, "DU/1974/141"⟩, ⟨2665, "DU/1974/141"⟩, ⟨2666, "DU/1974/141"⟩, ⟨2670, "DU/2003/2255"⟩, ⟨2674, "DU/1999/636"⟩, ⟨2679, "DU/2011/235"⟩, ⟨2702, "DU/1999/636"⟩, ⟨2703, "DU/1999/636"⟩, ⟨2707, "DU/1999/636"⟩, ⟨2711, "DU/1999/636"⟩, ⟨2712, "DU/1999/636"⟩, ⟨3217, "DU/1974/141"⟩, ⟨3228, "DU/2004/2135"⟩, ⟨3235, "DU/2011/1203"⟩, ⟨3285, "DU/2011/1371"⟩, ⟨3287, "DU/2011/1371"⟩, ⟨3290, "DU/2011/1371"⟩, ⟨3292, "DU/2011/1371"⟩, ⟨3294, "DU/1997/602"⟩, ⟨3295, "DU/2011/1371"⟩, ⟨3296, "DU/2011/1371"⟩, ⟨3301, "DU/2016/669"⟩, ⟨3311, "DU/2011/1371"⟩, ⟨3403, "DU/2002/1112"⟩, ⟨3404, "DU/2002/1112"⟩, ⟨3406, "DU/2002/1112"⟩, ⟨3407, "DU/2002/1112"⟩, ⟨3480, "DU/2002/1112"⟩, ⟨3501, "DU/1994/214"⟩, ⟨3522, "DU/1997/724"⟩, ⟨3546, "DU/1997/724"⟩, ⟨3548, "DU/1964/93"⟩, ⟨3560, "DU/1997/724"⟩, ⟨3579, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3606, "DU/1985/181"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_179

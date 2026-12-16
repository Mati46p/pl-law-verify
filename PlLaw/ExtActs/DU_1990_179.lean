import PlLaw.Ext

/-! DU/1990/179: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_179
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/181" => .uchylony
  | "DU/1990/180" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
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
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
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
  | "DU/2019/53" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1006" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1248" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1688" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2016/904"⟩, ⟨40, "DU/2018/1668"⟩, ⟨67, "DU/1996/491"⟩, ⟨80, "DU/2016/904"⟩, ⟨81, "DU/2016/904"⟩, ⟨96, "DU/2019/1214"⟩, ⟨98, "DU/2018/1668"⟩, ⟨135, "DU/1998/578"⟩, ⟨136, "DU/1998/578"⟩, ⟨154, "DU/1996/491"⟩, ⟨165, "DU/1996/491"⟩, ⟨170, "DU/1992/450"⟩, ⟨172, "DU/2010/1228"⟩, ⟨279, "DU/2019/125"⟩, ⟨280, "DU/2010/1228"⟩, ⟨282, "DU/1997/602"⟩, ⟨301, "DU/2014/24"⟩, ⟨350, "DU/2005/1493"⟩, ⟨355, "DU/1997/776"⟩, ⟨367, "DU/2001/1353"⟩, ⟨375, "DU/2005/1493"⟩, ⟨393, "DU/1964/296"⟩, ⟨416, "DU/1964/296"⟩, ⟨423, "DU/2001/1353"⟩, ⟨436, "DU/1964/93"⟩, ⟨439, "DU/1997/724"⟩, ⟨460, "DU/1964/296"⟩, ⟨464, "DU/1964/296"⟩, ⟨550, "DU/2013/628"⟩, ⟨551, "DU/2013/628"⟩, ⟨552, "DU/2013/628"⟩, ⟨563, "DU/2002/1204"⟩, ⟨582, "DU/2016/904"⟩, ⟨587, "DU/2010/857"⟩, ⟨588, "DU/2005/1538"⟩, ⟨588, "DU/2005/1539"⟩, ⟨591, "DU/2003/1568"⟩, ⟨591, "DU/1983/173"⟩, ⟨591, "DU/1997/24"⟩, ⟨591, "DU/1997/539"⟩, ⟨591, "DU/2017/1086"⟩, ⟨595, "DU/1997/554"⟩, ⟨596, "DU/2005/1411"⟩, ⟨626, "DU/2018/646"⟩, ⟨681, "DU/2019/125"⟩, ⟨683, "DU/2019/125"⟩, ⟨695, "DU/2019/125"⟩, ⟨711, "DU/2019/125"⟩, ⟨724, "DU/2019/125"⟩, ⟨727, "DU/2012/855"⟩, ⟨728, "DU/1997/939"⟩, ⟨729, "DU/1998/887"⟩, ⟨730, "DU/2000/1099"⟩, ⟨731, "DU/2004/1546"⟩, ⟨732, "DU/2005/1538"⟩, ⟨733, "DU/2015/1844"⟩, ⟨734, "DU/1997/934"⟩, ⟨735, "DU/2005/1537"⟩, ⟨736, "DU/2011/1175"⟩, ⟨737, "DU/2022/1488"⟩, ⟨741, "DU/1995/702"⟩, ⟨742, "DU/1997/926"⟩, ⟨743, "DU/1997/939"⟩, ⟨744, "DU/1998/887"⟩, ⟨745, "DU/2000/1099"⟩, ⟨746, "DU/2004/1546"⟩, ⟨747, "DU/2005/1538"⟩, ⟨748, "DU/2015/1844"⟩, ⟨749, "DU/2011/1175"⟩, ⟨767, "DU/1964/93"⟩, ⟨781, "DU/2019/53"⟩, ⟨807, "DU/2006/1592"⟩, ⟨807, "DU/1998/1016"⟩, ⟨809, "DU/1996/491"⟩, ⟨810, "DU/1996/491"⟩, ⟨812, "DU/2024/1221"⟩, ⟨813, "DU/2012/1529"⟩, ⟨813, "DU/2002/1204"⟩, ⟨839, "DU/2024/1221"⟩, ⟨851, "DU/2013/1635"⟩, ⟨856, "DU/1971/114"⟩, ⟨880, "DU/2019/125"⟩, ⟨895, "DU/1998/1118"⟩, ⟨909, "DU/2013/1635"⟩, ⟨918, "DU/2019/125"⟩, ⟨923, "DU/2014/24"⟩, ⟨924, "DU/2016/904"⟩, ⟨947, "DU/2014/24"⟩, ⟨948, "DU/2016/904"⟩, ⟨957, "DU/2019/125"⟩, ⟨982, "DU/2014/24"⟩, ⟨983, "DU/2016/904"⟩, ⟨986, "DU/2013/1650"⟩, ⟨986, "DU/2006/1043"⟩, ⟨1035, "DU/2019/125"⟩, ⟨1057, "DU/2019/125"⟩, ⟨1089, "DU/2017/59"⟩, ⟨1123, "DU/2017/59"⟩, ⟨1173, "DU/2001/1198"⟩, ⟨1269, "DU/2022/655"⟩, ⟨1278, "DU/2022/655"⟩, ⟨1308, "DU/1974/141"⟩, ⟨1313, "DU/1974/141"⟩, ⟨1328, "DU/2014/616"⟩, ⟨1381, "DU/2002/1679"⟩, ⟨1395, "DU/2017/59"⟩, ⟨1482, "DU/1996/491"⟩, ⟨1505, "DU/1996/491"⟩, ⟨1849, "DU/1982/230"⟩, ⟨1941, "DU/1991/234"⟩, ⟨1943, "DU/1991/234"⟩, ⟨1946, "DU/1991/234"⟩, ⟨1948, "DU/1991/234"⟩, ⟨1952, "DU/1998/887"⟩, ⟨1958, "DU/1998/1118"⟩, ⟨1976, "DU/1974/141"⟩, ⟨1977, "DU/1974/141"⟩, ⟨1978, "DU/1974/141"⟩, ⟨1980, "DU/1974/141"⟩, ⟨1981, "DU/1974/141"⟩, ⟨1989, "DU/1974/141"⟩, ⟨1993, "DU/1974/141"⟩, ⟨2013, "DU/1974/141"⟩, ⟨2033, "DU/2008/1570"⟩, ⟨2066, "DU/1974/141"⟩, ⟨2085, "DU/1974/141"⟩, ⟨2118, "DU/1974/141"⟩, ⟨2239, "DU/2021/2333"⟩, ⟨2262, "DU/1974/141"⟩, ⟨2263, "DU/1974/141"⟩, ⟨2264, "DU/1999/636"⟩, ⟨2354, "DU/1994/214"⟩, ⟨2377, "DU/2018/1560"⟩, ⟨2378, "DU/2021/2333"⟩, ⟨2406, "DU/1974/141"⟩, ⟨2407, "DU/1974/141"⟩, ⟨2408, "DU/1974/141"⟩, ⟨2409, "DU/1974/141"⟩, ⟨2410, "DU/1974/141"⟩, ⟨2411, "DU/1974/141"⟩, ⟨2415, "DU/2003/2255"⟩, ⟨2419, "DU/1999/636"⟩, ⟨2424, "DU/2011/235"⟩, ⟨2448, "DU/1999/636"⟩, ⟨2449, "DU/1999/636"⟩, ⟨2453, "DU/1999/636"⟩, ⟨2457, "DU/1999/636"⟩, ⟨2458, "DU/1999/636"⟩, ⟨2964, "DU/1974/141"⟩, ⟨2975, "DU/2004/2135"⟩, ⟨2982, "DU/2011/1203"⟩, ⟨3033, "DU/2011/1371"⟩, ⟨3035, "DU/2011/1371"⟩, ⟨3038, "DU/2011/1371"⟩, ⟨3040, "DU/2011/1371"⟩, ⟨3042, "DU/1997/602"⟩, ⟨3043, "DU/2011/1371"⟩, ⟨3044, "DU/2011/1371"⟩, ⟨3049, "DU/2016/669"⟩, ⟨3063, "DU/2011/1371"⟩, ⟨3080, "DU/1994/214"⟩, ⟨3101, "DU/1997/724"⟩, ⟨3125, "DU/1997/724"⟩, ⟨3127, "DU/1964/93"⟩, ⟨3139, "DU/1997/724"⟩, ⟨3159, "DU/2002/1679"⟩, ⟨3190, "DU/2024/1562"⟩, ⟨3191, "DU/2024/1089"⟩, ⟨3193, "DU/2025/179"⟩, ⟨3194, "DU/2024/1248"⟩, ⟨3198, "DU/2024/1222"⟩, ⟨3199, "DU/2024/1688"⟩, ⟨3245, "DU/2024/1871"⟩, ⟨3246, "DU/2024/1473"⟩, ⟨3248, "DU/1996/461"⟩, ⟨3250, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3186, "DU/1985/181"⟩, ⟨3192, "DU/2024/1006"⟩, ⟨3261, "DU/1990/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_179

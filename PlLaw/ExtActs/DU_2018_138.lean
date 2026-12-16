import PlLaw.Ext

/-! DU/2018/138: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_138
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/70" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/356" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/760" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1996/356"⟩, ⟨18, "DU/1997/553"⟩, ⟨18, "DU/1996/491"⟩, ⟨36, "DU/2016/904"⟩, ⟨37, "DU/2002/985"⟩, ⟨53, "DU/2020/2320"⟩, ⟨65, "DU/2008/1505"⟩, ⟨82, "DU/2006/1592"⟩, ⟨86, "DU/1996/491"⟩, ⟨159, "DU/1997/555"⟩, ⟨266, "DU/2013/628"⟩, ⟨267, "DU/2013/628"⟩, ⟨268, "DU/2013/628"⟩, ⟨326, "DU/2018/646"⟩, ⟨340, "DU/2002/676"⟩, ⟨362, "DU/2014/24"⟩, ⟨366, "DU/2011/1371"⟩, ⟨367, "DU/2016/904"⟩, ⟨369, "DU/2019/125"⟩, ⟨389, "DU/2024/1221"⟩, ⟨390, "DU/2012/1529"⟩, ⟨391, "DU/2002/1204"⟩, ⟨413, "DU/2024/1221"⟩, ⟨421, "DU/1996/491"⟩, ⟨424, "DU/1996/491"⟩, ⟨429, "DU/1992/450"⟩, ⟨431, "DU/2010/1228"⟩, ⟨461, "DU/2006/1592"⟩, ⟨463, "DU/1996/491"⟩, ⟨472, "DU/1981/101"⟩, ⟨477, "DU/1993/34"⟩, ⟨478, "DU/1984/24"⟩, ⟨491, "DU/2006/1592"⟩, ⟨502, "DU/2010/1228"⟩, ⟨557, "DU/2022/655"⟩, ⟨563, "DU/1960/168"⟩, ⟨578, "DU/2010/1228"⟩, ⟨616, "DU/1974/141"⟩, ⟨621, "DU/1974/141"⟩, ⟨636, "DU/2014/616"⟩, ⟨663, "DU/2010/1228"⟩, ⟨670, "DU/1974/141"⟩, ⟨682, "DU/1996/491"⟩, ⟨760, "DU/2010/1228"⟩, ⟨926, "DU/1982/230"⟩, ⟨1024, "DU/1974/141"⟩, ⟨1025, "DU/1974/141"⟩, ⟨1026, "DU/1974/141"⟩, ⟨1028, "DU/1974/141"⟩, ⟨1033, "DU/1974/141"⟩, ⟨1037, "DU/1974/141"⟩, ⟨1058, "DU/1974/141"⟩, ⟨1075, "DU/1997/679"⟩, ⟨1079, "DU/1996/491"⟩, ⟨1109, "DU/1998/1117"⟩, ⟨1114, "DU/2011/1203"⟩, ⟨1147, "DU/2004/2135"⟩, ⟨1153, "DU/1998/887"⟩, ⟨1157, "DU/1998/887"⟩, ⟨1159, "DU/1998/1118"⟩, ⟨1160, "DU/1998/887"⟩, ⟨1199, "DU/1974/141"⟩, ⟨1216, "DU/1974/141"⟩, ⟨1260, "DU/1974/141"⟩, ⟨1356, "DU/2021/2333"⟩, ⟨1379, "DU/1994/214"⟩, ⟨1401, "DU/2018/1560"⟩, ⟨1402, "DU/2021/2333"⟩, ⟨1423, "DU/1974/141"⟩, ⟨1424, "DU/1974/141"⟩, ⟨1425, "DU/1999/636"⟩, ⟨1582, "DU/1994/214"⟩, ⟨1592, "DU/1974/141"⟩, ⟨1593, "DU/1974/141"⟩, ⟨1594, "DU/1974/141"⟩, ⟨1595, "DU/1974/141"⟩, ⟨1599, "DU/2003/2255"⟩, ⟨1603, "DU/1999/636"⟩, ⟨1608, "DU/2011/235"⟩, ⟨1632, "DU/2014/616"⟩, ⟨1636, "DU/1964/296"⟩, ⟨1638, "DU/1999/636"⟩, ⟨1639, "DU/1999/636"⟩, ⟨1643, "DU/1999/636"⟩, ⟨1645, "DU/1999/636"⟩, ⟨1646, "DU/1999/636"⟩, ⟨1705, "DU/1974/141"⟩, ⟨2122, "DU/1994/214"⟩, ⟨2141, "DU/1997/724"⟩, ⟨2163, "DU/1997/724"⟩, ⟨2166, "DU/1964/93"⟩, ⟨2174, "DU/1997/724"⟩, ⟨2194, "DU/2002/1679"⟩, ⟨2205, "DU/2001/1353"⟩, ⟨2253, "DU/1960/168"⟩, ⟨2277, "DU/1995/433"⟩, ⟨2285, "DU/1994/214"⟩, ⟨2304, "DU/1960/168"⟩, ⟨2326, "DU/1964/296"⟩, ⟨2327, "DU/1966/151"⟩, ⟨2328, "DU/1985/49"⟩, ⟨2329, "DU/1990/179"⟩, ⟨2330, "DU/1990/462"⟩, ⟨2331, "DU/1997/602"⟩, ⟨2332, "DU/2001/1353"⟩, ⟨2333, "DU/2014/616"⟩, ⟨2334, "DU/2014/1822"⟩, ⟨2335, "DU/2015/1322"⟩, ⟨2338, "DU/1960/168"⟩, ⟨2340, "DU/1990/179"⟩, ⟨2341, "DU/1990/462"⟩, ⟨2342, "DU/1990/461"⟩, ⟨2343, "DU/1994/214"⟩, ⟨2344, "DU/1994/36"⟩, ⟨2345, "DU/1997/602"⟩, ⟨2346, "DU/1999/548"⟩, ⟨2347, "DU/2002/1112"⟩, ⟨2349, "DU/2004/2135"⟩, ⟨2351, "DU/2006/1410"⟩, ⟨2352, "DU/2011/1203"⟩, ⟨2353, "DU/2014/1822"⟩, ⟨2354, "DU/2015/1322"⟩, ⟨2355, "DU/2016/904"⟩, ⟨2375, "DU/2024/1222"⟩, ⟨2379, "DU/1994/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2205, "DU/2001/1403"⟩, ⟨2206, "DU/2001/1403"⟩, ⟨2283, "DU/1959/70"⟩, ⟨2305, "DU/2016/352"⟩, ⟨2339, "DU/1967/220"⟩, ⟨2348, "DU/2003/760"⟩, ⟨2350, "DU/2005/1365"⟩, ⟨2372, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_138

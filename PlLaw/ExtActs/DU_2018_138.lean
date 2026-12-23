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
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/733" => .obowiazujacy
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
  | "DU/2008/1055" => .obowiazujacy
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1996/356"⟩, ⟨18, "DU/1997/553"⟩, ⟨18, "DU/1996/491"⟩, ⟨35, "DU/2016/904"⟩, ⟨36, "DU/2002/985"⟩, ⟨51, "DU/2020/2320"⟩, ⟨63, "DU/2008/1505"⟩, ⟨80, "DU/2006/1592"⟩, ⟨84, "DU/1996/491"⟩, ⟨156, "DU/1997/555"⟩, ⟨261, "DU/2013/628"⟩, ⟨262, "DU/2013/628"⟩, ⟨263, "DU/2013/628"⟩, ⟨275, "DU/2002/1112"⟩, ⟨276, "DU/2008/1055"⟩, ⟨277, "DU/2013/628"⟩, ⟨325, "DU/2018/646"⟩, ⟨339, "DU/2002/676"⟩, ⟨360, "DU/2014/24"⟩, ⟨364, "DU/2011/1371"⟩, ⟨365, "DU/2016/904"⟩, ⟨367, "DU/2019/125"⟩, ⟨388, "DU/2024/1221"⟩, ⟨389, "DU/2012/1529"⟩, ⟨390, "DU/2002/1204"⟩, ⟨411, "DU/2024/1221"⟩, ⟨412, "DU/2024/1221"⟩, ⟨419, "DU/1996/491"⟩, ⟨422, "DU/1996/491"⟩, ⟨427, "DU/1992/450"⟩, ⟨429, "DU/2010/1228"⟩, ⟨457, "DU/2006/1592"⟩, ⟨459, "DU/1996/491"⟩, ⟨468, "DU/1981/101"⟩, ⟨473, "DU/1993/34"⟩, ⟨474, "DU/1984/24"⟩, ⟨487, "DU/2006/1592"⟩, ⟨498, "DU/2010/1228"⟩, ⟨550, "DU/2022/655"⟩, ⟨556, "DU/1960/168"⟩, ⟨571, "DU/2010/1228"⟩, ⟨609, "DU/1974/141"⟩, ⟨614, "DU/1974/141"⟩, ⟨629, "DU/2014/616"⟩, ⟨656, "DU/2010/1228"⟩, ⟨663, "DU/1974/141"⟩, ⟨675, "DU/1996/491"⟩, ⟨754, "DU/2010/1228"⟩, ⟨920, "DU/1982/230"⟩, ⟨1014, "DU/1974/141"⟩, ⟨1015, "DU/1974/141"⟩, ⟨1016, "DU/1974/141"⟩, ⟨1018, "DU/1974/141"⟩, ⟨1023, "DU/1974/141"⟩, ⟨1027, "DU/1974/141"⟩, ⟨1046, "DU/1974/141"⟩, ⟨1063, "DU/1997/679"⟩, ⟨1067, "DU/1996/491"⟩, ⟨1097, "DU/1998/1117"⟩, ⟨1102, "DU/2011/1203"⟩, ⟨1134, "DU/2004/2135"⟩, ⟨1140, "DU/1998/887"⟩, ⟨1144, "DU/1998/887"⟩, ⟨1146, "DU/1998/1118"⟩, ⟨1147, "DU/1998/887"⟩, ⟨1185, "DU/1974/141"⟩, ⟨1201, "DU/1974/141"⟩, ⟨1281, "DU/2002/1679"⟩, ⟨1310, "DU/1974/141"⟩, ⟨1404, "DU/2021/2333"⟩, ⟨1429, "DU/1994/214"⟩, ⟨1450, "DU/2018/1560"⟩, ⟨1451, "DU/2021/2333"⟩, ⟨1472, "DU/1974/141"⟩, ⟨1473, "DU/1974/141"⟩, ⟨1474, "DU/1999/636"⟩, ⟨1544, "DU/1960/168"⟩, ⟨1592, "DU/1964/93"⟩, ⟨1592, "DU/2001/733"⟩, ⟨1641, "DU/1997/776"⟩, ⟨1645, "DU/2001/733"⟩, ⟨1646, "DU/1966/151"⟩, ⟨1702, "DU/1998/1118"⟩, ⟨1708, "DU/1994/214"⟩, ⟨1716, "DU/1974/141"⟩, ⟨1717, "DU/1974/141"⟩, ⟨1718, "DU/1974/141"⟩, ⟨1719, "DU/1974/141"⟩, ⟨1720, "DU/1974/141"⟩, ⟨1721, "DU/1974/141"⟩, ⟨1725, "DU/2003/2255"⟩, ⟨1729, "DU/1999/636"⟩, ⟨1734, "DU/2011/235"⟩, ⟨1757, "DU/2014/616"⟩, ⟨1761, "DU/1964/296"⟩, ⟨1763, "DU/1999/636"⟩, ⟨1764, "DU/1999/636"⟩, ⟨1768, "DU/1999/636"⟩, ⟨1770, "DU/1999/636"⟩, ⟨1771, "DU/1999/636"⟩, ⟨1830, "DU/1974/141"⟩, ⟨2247, "DU/1994/214"⟩, ⟨2266, "DU/1997/724"⟩, ⟨2288, "DU/1997/724"⟩, ⟨2291, "DU/1964/93"⟩, ⟨2299, "DU/1997/724"⟩, ⟨2318, "DU/2002/1679"⟩, ⟨2425, "DU/2001/1353"⟩, ⟨2472, "DU/1960/168"⟩, ⟨2496, "DU/1995/433"⟩, ⟨2504, "DU/1994/214"⟩, ⟨2523, "DU/1960/168"⟩, ⟨2545, "DU/1964/296"⟩, ⟨2546, "DU/1966/151"⟩, ⟨2547, "DU/1985/49"⟩, ⟨2548, "DU/1990/179"⟩, ⟨2549, "DU/1990/462"⟩, ⟨2550, "DU/1997/602"⟩, ⟨2551, "DU/2001/1353"⟩, ⟨2552, "DU/2014/616"⟩, ⟨2553, "DU/2014/1822"⟩, ⟨2554, "DU/2015/1322"⟩, ⟨2556, "DU/1960/168"⟩, ⟨2558, "DU/1990/179"⟩, ⟨2559, "DU/1990/462"⟩, ⟨2560, "DU/1990/461"⟩, ⟨2561, "DU/1994/214"⟩, ⟨2562, "DU/1994/36"⟩, ⟨2563, "DU/1997/602"⟩, ⟨2564, "DU/1999/548"⟩, ⟨2565, "DU/2002/1112"⟩, ⟨2567, "DU/2004/2135"⟩, ⟨2569, "DU/2006/1410"⟩, ⟨2570, "DU/2011/1203"⟩, ⟨2571, "DU/2014/1822"⟩, ⟨2572, "DU/2015/1322"⟩, ⟨2573, "DU/2016/904"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2425, "DU/2001/1403"⟩, ⟨2426, "DU/2001/1403"⟩, ⟨2502, "DU/1959/70"⟩, ⟨2524, "DU/2016/352"⟩, ⟨2557, "DU/1967/220"⟩, ⟨2566, "DU/2003/760"⟩, ⟨2568, "DU/2005/1365"⟩, ⟨2589, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_138

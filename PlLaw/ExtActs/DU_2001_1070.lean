import PlLaw.Ext

/-! DU/2001/1070: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1070
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/137" => .uchylony
  | "DU/1989/436" => .uchylony
  | "DU/1993/284" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1997/443" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/428" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/577" => .uchylony
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2021/1797" => .uchylony
  | "DU/2021/1995" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1166" => .uchylony
  | "DU/2022/1184" => .uchylony
  | "DU/2022/1268" => .obowiazujacy
  | "DU/2022/1799" => .uchylony
  | "DU/2022/217" => .obowiazujacy
  | "DU/2022/2189" => .uchylony
  | "DU/2022/2250" => .uchylony
  | "DU/2022/2492" => .uchylony
  | "DU/2022/2527" => .uchylony
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2022/2695" => .obowiazujacy
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/1093" => .uchylony
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1206" => .obowiazujacy
  | "DU/2023/1230" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1280" => .uchylony
  | "DU/2023/1360" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1606" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1834" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1872" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/204" => .uchylony
  | "DU/2023/2119" => .uchylony
  | "DU/2023/217" => .uchylony
  | "DU/2023/2780" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/342" => .uchylony
  | "DU/2023/497" => .obowiazujacy
  | "DU/2023/57" => .uchylony
  | "DU/2023/614" => .obowiazujacy
  | "DU/2023/646" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2023/756" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2024/104" => .uchylony
  | "DU/2024/37" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/1070"⟩, ⟨1, "DU/2022/2642"⟩, ⟨2, "DU/2023/289"⟩, ⟨3, "DU/2023/614"⟩, ⟨4, "DU/2023/1030"⟩, ⟨5, "DU/2023/1860"⟩, ⟨6, "DU/2023/1606"⟩, ⟨7, "DU/2023/1615"⟩, ⟨9, "DU/2022/2642"⟩, ⟨10, "DU/2023/289"⟩, ⟨11, "DU/2023/614"⟩, ⟨12, "DU/2023/1030"⟩, ⟨13, "DU/2023/1860"⟩, ⟨14, "DU/2023/1606"⟩, ⟨15, "DU/2023/1615"⟩, ⟨50, "DU/2009/1240"⟩, ⟨86, "DU/1964/296"⟩, ⟨88, "DU/1964/296"⟩, ⟨89, "DU/1964/296"⟩, ⟨92, "DU/1964/296"⟩, ⟨93, "DU/1964/296"⟩, ⟨94, "DU/1964/296"⟩, ⟨95, "DU/1964/296"⟩, ⟨121, "DU/1993/284"⟩, ⟨223, "DU/2022/217"⟩, ⟨223, "DU/2022/2695"⟩, ⟨223, "DU/2009/157"⟩, ⟨321, "DU/2009/1240"⟩, ⟨342, "DU/2018/1668"⟩, ⟨346, "DU/2005/114"⟩, ⟨369, "DU/1998/1125"⟩, ⟨562, "DU/1964/296"⟩, ⟨563, "DU/1997/555"⟩, ⟨615, "DU/2022/1268"⟩, ⟨615, "DU/2023/1860"⟩, ⟨615, "DU/1982/124"⟩, ⟨615, "DU/1982/145"⟩, ⟨654, "DU/1997/740"⟩, ⟨717, "DU/2023/1234"⟩, ⟨717, "DU/2016/1579"⟩, ⟨719, "DU/2023/497"⟩, ⟨719, "DU/2023/1195"⟩, ⟨719, "DU/2023/1872"⟩, ⟨719, "DU/2006/1592"⟩, ⟨742, "DU/2006/1592"⟩, ⟨743, "DU/2006/1592"⟩, ⟨762, "DU/1983/173"⟩, ⟨776, "DU/2023/1532"⟩, ⟨776, "DU/2023/1672"⟩, ⟨776, "DU/2018/5"⟩, ⟨789, "DU/2023/1394"⟩, ⟨789, "DU/2023/1615"⟩, ⟨789, "DU/1982/124"⟩, ⟨938, "DU/1974/141"⟩, ⟨1001, "DU/2023/1963"⟩, ⟨1001, "DU/1971/114"⟩, ⟨1001, "DU/2001/1148"⟩, ⟨1012, "DU/1997/555"⟩, ⟨1028, "DU/2023/1030"⟩, ⟨1028, "DU/2023/1532"⟩, ⟨1028, "DU/2010/1228"⟩, ⟨1051, "DU/2023/825"⟩, ⟨1051, "DU/2023/1723"⟩, ⟨1051, "DU/2005/1538"⟩, ⟨1061, "DU/2010/1228"⟩, ⟨1062, "DU/2022/902"⟩, ⟨1062, "DU/2001/1198"⟩, ⟨1074, "DU/2001/1198"⟩, ⟨1090, "DU/2023/1429"⟩, ⟨1090, "DU/2023/1672"⟩, ⟨1090, "DU/1998/1118"⟩, ⟨1106, "DU/2023/1429"⟩, ⟨1106, "DU/2023/1672"⟩, ⟨1106, "DU/1998/887"⟩, ⟨1107, "DU/2023/1429"⟩, ⟨1107, "DU/2023/1860"⟩, ⟨1107, "DU/2016/177"⟩, ⟨1147, "DU/1999/636"⟩, ⟨1148, "DU/1999/636"⟩, ⟨1149, "DU/1999/636"⟩, ⟨1152, "DU/2023/1429"⟩, ⟨1152, "DU/2011/235"⟩, ⟨1155, "DU/1999/636"⟩, ⟨1156, "DU/1999/636"⟩, ⟨1164, "DU/2002/1673"⟩, ⟨1178, "DU/1964/296"⟩, ⟨1238, "DU/1974/141"⟩, ⟨1280, "DU/2009/157"⟩, ⟨1370, "DU/1971/114"⟩, ⟨1370, "DU/2001/1148"⟩, ⟨1393, "DU/2023/1615"⟩, ⟨1393, "DU/1997/753"⟩, ⟨1393, "DU/2002/1269"⟩, ⟨1393, "DU/2018/5"⟩, ⟨1588, "DU/1974/141"⟩, ⟨1667, "DU/1974/141"⟩, ⟨1682, "DU/1974/141"⟩, ⟨1733, "DU/1998/1125"⟩, ⟨1772, "DU/1964/296"⟩, ⟨1780, "DU/2023/803"⟩, ⟨1780, "DU/1960/168"⟩, ⟨1781, "DU/1960/168"⟩, ⟨1788, "DU/1964/296"⟩, ⟨1803, "DU/1964/296"⟩, ⟨1847, "DU/2017/2217"⟩, ⟨1877, "DU/1960/168"⟩, ⟨1921, "DU/1998/887"⟩, ⟨1922, "DU/2023/1429"⟩, ⟨1922, "DU/2023/1834"⟩, ⟨1922, "DU/1994/214"⟩, ⟨1940, "DU/2023/1123"⟩, ⟨1940, "DU/2023/1234"⟩, ⟨1940, "DU/2023/1703"⟩, ⟨1940, "DU/2005/565"⟩, ⟨1941, "DU/2005/565"⟩, ⟨1956, "DU/2023/1206"⟩, ⟨1956, "DU/2019/125"⟩, ⟨1957, "DU/2019/125"⟩, ⟨1960, "DU/2019/125"⟩, ⟨1963, "DU/2019/125"⟩, ⟨1964, "DU/2019/125"⟩, ⟨1965, "DU/2019/125"⟩, ⟨2002, "DU/2009/1240"⟩, ⟨2024, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/217"⟩, ⟨50, "DU/2023/1270"⟩, ⟨86, "DU/2023/1550"⟩, ⟨342, "DU/2023/742"⟩, ⟨346, "DU/2024/104"⟩, ⟨369, "DU/2018/577"⟩, ⟨563, "DU/2024/37"⟩, ⟨615, "DU/2022/1184"⟩, ⟨615, "DU/2022/1166"⟩, ⟨654, "DU/2021/1995"⟩, ⟨717, "DU/2021/1797"⟩, ⟨719, "DU/2023/342"⟩, ⟨720, "DU/1999/428"⟩, ⟨720, "DU/1997/443"⟩, ⟨762, "DU/2020/164"⟩, ⟨776, "DU/2023/1093"⟩, ⟨789, "DU/2022/1799"⟩, ⟨938, "DU/2023/1465"⟩, ⟨1001, "DU/2023/2119"⟩, ⟨1001, "DU/2022/1124"⟩, ⟨1028, "DU/2023/756"⟩, ⟨1051, "DU/2023/646"⟩, ⟨1051, "DU/2023/1941"⟩, ⟨1090, "DU/2023/1251"⟩, ⟨1106, "DU/2023/1230"⟩, ⟨1106, "DU/2023/1941"⟩, ⟨1107, "DU/2023/1360"⟩, ⟨1147, "DU/2023/2780"⟩, ⟨1152, "DU/2023/204"⟩, ⟨1164, "DU/2022/2189"⟩, ⟨1393, "DU/2022/2250"⟩, ⟨1393, "DU/2022/2492"⟩, ⟨1780, "DU/2023/775"⟩, ⟨1847, "DU/2022/2527"⟩, ⟨1922, "DU/2023/1280"⟩, ⟨1940, "DU/2023/57"⟩, ⟨2043, "DU/1989/436"⟩, ⟨2085, "DU/1994/25"⟩, ⟨2085, "DU/1985/137"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1070

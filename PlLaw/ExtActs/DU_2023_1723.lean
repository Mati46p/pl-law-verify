import PlLaw.Ext

/-! DU/2023/1723: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1723
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2019/875" => .obowiazujacy
  | "DU/2020/2157" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2445" => .uchylony
  | "DU/2022/1002" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/133" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1581" => .uchylony
  | "DU/2022/1595" => .uchylony
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/187" => .uchylony
  | "DU/2022/1900" => .uchylony
  | "DU/2022/2244" => .uchylony
  | "DU/2022/2277" => .uchylony
  | "DU/2022/2309" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2360" => .uchylony
  | "DU/2022/2500" => .uchylony
  | "DU/2022/2536" => .uchylony
  | "DU/2022/2554" => .uchylony
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2666" => .uchylony
  | "DU/2023/1015" => .uchylony
  | "DU/2023/1028" => .uchylony
  | "DU/2023/1059" => .obowiazujacy
  | "DU/2023/1080" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1111" => .uchylony
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1124" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1278" => .uchylony
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1327" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/1542" => .uchylony
  | "DU/2023/1586" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/170" => .uchylony
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/188" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/380" => .uchylony
  | "DU/2023/414" => .uchylony
  | "DU/2023/46" => .uchylony
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/614" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/646" => .uchylony
  | "DU/2023/656" => .uchylony
  | "DU/2023/681" => .uchylony
  | "DU/2023/735" => .uchylony
  | "DU/2023/753" => .uchylony
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1088"⟩, ⟨0, "DU/2023/1489"⟩, ⟨0, "DU/1990/462"⟩, ⟨5, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨22, "DU/2023/614"⟩, ⟨22, "DU/2023/1234"⟩, ⟨22, "DU/1995/702"⟩, ⟨25, "DU/1997/939"⟩, ⟨125, "DU/2023/1463"⟩, ⟨125, "DU/2000/959"⟩, ⟨126, "DU/2000/1099"⟩, ⟨151, "DU/2000/1252"⟩, ⟨160, "DU/2001/1351"⟩, ⟨161, "DU/2023/825"⟩, ⟨161, "DU/2003/535"⟩, ⟨164, "DU/2022/2640"⟩, ⟨164, "DU/2023/1123"⟩, ⟨164, "DU/2023/1394"⟩, ⟨164, "DU/2003/1152"⟩, ⟨205, "DU/2004/871"⟩, ⟨208, "DU/2023/1429"⟩, ⟨215, "DU/2023/825"⟩, ⟨215, "DU/2004/1546"⟩, ⟨399, "DU/2023/825"⟩, ⟨399, "DU/2005/1539"⟩, ⟨449, "DU/2005/1537"⟩, ⟨508, "DU/2023/825"⟩, ⟨508, "DU/2005/1538"⟩, ⟨511, "DU/1997/939"⟩, ⟨763, "DU/2023/240"⟩, ⟨763, "DU/2023/347"⟩, ⟨763, "DU/2006/708"⟩, ⟨764, "DU/2023/825"⟩, ⟨764, "DU/2023/1705"⟩, ⟨764, "DU/2006/1119"⟩, ⟨798, "DU/2023/1598"⟩, ⟨798, "DU/2009/11"⟩, ⟨803, "DU/2023/1394"⟩, ⟨803, "DU/2023/1407"⟩, ⟨803, "DU/2012/855"⟩, ⟨806, "DU/2023/1285"⟩, ⟨806, "DU/2023/1394"⟩, ⟨806, "DU/2011/715"⟩, ⟨807, "DU/2022/2640"⟩, ⟨807, "DU/2023/1394"⟩, ⟨807, "DU/2011/1175"⟩, ⟨929, "DU/2023/825"⟩, ⟨929, "DU/2015/238"⟩, ⟨936, "DU/1994/591"⟩, ⟨939, "DU/2015/978"⟩, ⟨944, "DU/2020/568"⟩, ⟨944, "DU/2020/2157"⟩, ⟨944, "DU/2023/1586"⟩, ⟨944, "DU/2015/1240"⟩, ⟨947, "DU/2022/1488"⟩, ⟨947, "DU/2022/2640"⟩, ⟨947, "DU/2023/556"⟩, ⟨947, "DU/2023/825"⟩, ⟨947, "DU/2023/1285"⟩, ⟨947, "DU/2015/1348"⟩, ⟨948, "DU/2015/1513"⟩, ⟨949, "DU/2023/614"⟩, ⟨949, "DU/2023/825"⟩, ⟨949, "DU/2015/1844"⟩, ⟨1014, "DU/2016/1947"⟩, ⟨1015, "DU/2017/1089"⟩, ⟨1027, "DU/2017/2486"⟩, ⟨1078, "DU/2023/1285"⟩, ⟨1078, "DU/2018/723"⟩, ⟨1089, "DU/2018/2215"⟩, ⟨1092, "DU/2023/1429"⟩, ⟨1092, "DU/2020/374"⟩, ⟨1093, "DU/2021/2054"⟩, ⟨1093, "DU/2022/1265"⟩, ⟨1094, "DU/2021/2328"⟩, ⟨1094, "DU/2022/1002"⟩, ⟨1094, "DU/2022/1715"⟩, ⟨1094, "DU/2023/1123"⟩, ⟨1094, "DU/2023/1234"⟩, ⟨1095, "DU/2022/1488"⟩, ⟨1104, "DU/2022/2339"⟩, ⟨1109, "DU/2023/825"⟩, ⟨1112, "DU/2023/1059"⟩, ⟨1112, "DU/2023/1705"⟩, ⟨1132, "DU/2018/2243"⟩, ⟨1132, "DU/2019/875"⟩, ⟨1132, "DU/2019/2217"⟩, ⟨1178, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1080"⟩, ⟨5, "DU/2022/2647"⟩, ⟨11, "DU/2022/2587"⟩, ⟨22, "DU/2022/2500"⟩, ⟨25, "DU/2022/2324"⟩, ⟨125, "DU/2023/170"⟩, ⟨126, "DU/2023/380"⟩, ⟨151, "DU/2022/1595"⟩, ⟨160, "DU/2022/1581"⟩, ⟨161, "DU/2022/1520"⟩, ⟨164, "DU/2022/2277"⟩, ⟨205, "DU/2022/133"⟩, ⟨208, "DU/2023/735"⟩, ⟨208, "DU/2004/1001"⟩, ⟨215, "DU/2023/681"⟩, ⟨399, "DU/2022/2554"⟩, ⟨449, "DU/2023/188"⟩, ⟨508, "DU/2023/646"⟩, ⟨763, "DU/2022/1900"⟩, ⟨764, "DU/2023/753"⟩, ⟨798, "DU/2023/1542"⟩, ⟨803, "DU/2023/1278"⟩, ⟨806, "DU/2023/1028"⟩, ⟨807, "DU/2022/2360"⟩, ⟨929, "DU/2022/2244"⟩, ⟨939, "DU/2022/2309"⟩, ⟨944, "DU/2018/2232"⟩, ⟨944, "DU/2021/2445"⟩, ⟨944, "DU/2022/2666"⟩, ⟨947, "DU/2022/187"⟩, ⟨948, "DU/2022/2536"⟩, ⟨949, "DU/2023/656"⟩, ⟨1014, "DU/2023/615"⟩, ⟨1015, "DU/2023/1015"⟩, ⟨1027, "DU/2023/1111"⟩, ⟨1078, "DU/2023/1124"⟩, ⟨1089, "DU/2023/46"⟩, ⟨1092, "DU/2023/1327"⟩, ⟨1095, "DU/2023/414"⟩, ⟨1178, "DU/2020/344"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1723

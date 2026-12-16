import PlLaw.Ext

/-! DU/1992/86: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_86
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/362" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2016/68" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2021/1666" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2025/1846" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1991/350"⟩, ⟨78, "DU/2006/1353"⟩, ⟨79, "DU/2016/1206"⟩, ⟨80, "DU/2018/1629"⟩, ⟨110, "DU/1994/591"⟩, ⟨112, "DU/1964/93"⟩, ⟨121, "DU/2015/978"⟩, ⟨123, "DU/2004/535"⟩, ⟨124, "DU/2009/100"⟩, ⟨148, "DU/2005/1538"⟩, ⟨162, "DU/2005/1538"⟩, ⟨164, "DU/2018/723"⟩, ⟨166, "DU/2001/508"⟩, ⟨171, "DU/2018/1668"⟩, ⟨172, "DU/2018/1668"⟩, ⟨173, "DU/2010/619"⟩, ⟨174, "DU/2010/619"⟩, ⟨175, "DU/2010/618"⟩, ⟨176, "DU/2010/618"⟩, ⟨181, "DU/2019/534"⟩, ⟨186, "DU/2018/1668"⟩, ⟨187, "DU/2018/1668"⟩, ⟨188, "DU/2018/1668"⟩, ⟨193, "DU/2004/1546"⟩, ⟨195, "DU/2014/1146"⟩, ⟨195, "DU/2022/1079"⟩, ⟨202, "DU/2018/2215"⟩, ⟨203, "DU/2013/403"⟩, ⟨207, "DU/2023/326"⟩, ⟨222, "DU/2009/1240"⟩, ⟨225, "DU/2017/1566"⟩, ⟨243, "DU/1998/887"⟩, ⟨244, "DU/1998/887"⟩, ⟨248, "DU/2004/2135"⟩, ⟨250, "DU/2016/996"⟩, ⟨252, "DU/2000/1321"⟩, ⟨254, "DU/2017/1089"⟩, ⟨255, "DU/2021/1666"⟩, ⟨259, "DU/2017/648"⟩, ⟨267, "DU/2023/326"⟩, ⟨282, "DU/1997/939"⟩, ⟨287, "DU/1997/939"⟩, ⟨323, "DU/1991/350"⟩, ⟨327, "DU/1991/350"⟩, ⟨366, "DU/1997/939"⟩, ⟨383, "DU/2006/1353"⟩, ⟨454, "DU/2019/2200"⟩, ⟨470, "DU/2016/996"⟩, ⟨471, "DU/2011/654"⟩, ⟨471, "DU/2025/1846"⟩, ⟨583, "DU/2019/2019"⟩, ⟨584, "DU/2000/983"⟩, ⟨587, "DU/2003/2221"⟩, ⟨631, "DU/2018/646"⟩, ⟨634, "DU/2018/646"⟩, ⟨639, "DU/2018/646"⟩, ⟨678, "DU/2009/1240"⟩, ⟨698, "DU/1997/939"⟩, ⟨712, "DU/2000/1037"⟩, ⟨719, "DU/2013/888"⟩, ⟨720, "DU/2025/620"⟩, ⟨720, "DU/2002/1679"⟩, ⟨721, "DU/1991/350"⟩, ⟨730, "DU/2000/1037"⟩, ⟨760, "DU/2006/1353"⟩, ⟨790, "DU/2016/996"⟩, ⟨805, "DU/2000/1252"⟩, ⟨807, "DU/2000/1252"⟩, ⟨815, "DU/2016/996"⟩, ⟨816, "DU/2016/996"⟩, ⟨819, "DU/1997/939"⟩, ⟨820, "DU/2000/1252"⟩, ⟨828, "DU/1997/776"⟩, ⟨845, "DU/2018/646"⟩, ⟨853, "DU/2000/1252"⟩, ⟨897, "DU/2013/888"⟩, ⟨913, "DU/1997/934"⟩, ⟨922, "DU/1997/939"⟩, ⟨930, "DU/1997/939"⟩, ⟨931, "DU/2000/1252"⟩, ⟨935, "DU/2000/1252"⟩, ⟨947, "DU/1997/939"⟩, ⟨963, "DU/2004/1291"⟩, ⟨1000, "DU/2024/1221"⟩, ⟨1032, "DU/1991/350"⟩, ⟨1033, "DU/1991/350"⟩, ⟨1035, "DU/1991/350"⟩, ⟨1055, "DU/1991/350"⟩, ⟨1057, "DU/1998/887"⟩, ⟨1063, "DU/2006/1353"⟩, ⟨1128, "DU/1997/939"⟩, ⟨1129, "DU/1997/939"⟩, ⟨1131, "DU/2005/1538"⟩, ⟨1133, "DU/2015/1844"⟩, ⟨1134, "DU/2015/1844"⟩, ⟨1135, "DU/1997/934"⟩, ⟨1136, "DU/1997/934"⟩, ⟨1137, "DU/1997/934"⟩, ⟨1138, "DU/1997/934"⟩, ⟨1139, "DU/1997/934"⟩, ⟨1140, "DU/2004/1207"⟩, ⟨1143, "DU/2005/1538"⟩, ⟨1144, "DU/2011/715"⟩, ⟨1165, "DU/2018/646"⟩, ⟨1169, "DU/2018/646"⟩, ⟨1175, "DU/2006/1353"⟩, ⟨1196, "DU/2018/317"⟩, ⟨1197, "DU/1997/602"⟩, ⟨1198, "DU/1997/602"⟩, ⟨1230, "DU/1991/350"⟩, ⟨1236, "DU/2003/873"⟩, ⟨1239, "DU/2024/1685"⟩, ⟨1246, "DU/2001/639"⟩, ⟨1247, "DU/2005/202"⟩, ⟨1248, "DU/2015/1688"⟩, ⟨1249, "DU/2009/666"⟩, ⟨1250, "DU/2013/888"⟩, ⟨1250, "DU/2015/1916"⟩, ⟨1251, "DU/1982/230"⟩, ⟨1302, "DU/1997/776"⟩, ⟨1346, "DU/1991/350"⟩, ⟨1346, "DU/2017/59"⟩, ⟨1347, "DU/1998/887"⟩, ⟨1349, "DU/1991/350"⟩, ⟨1349, "DU/2025/620"⟩, ⟨1350, "DU/1998/887"⟩, ⟨1352, "DU/2015/1844"⟩, ⟨1370, "DU/1997/553"⟩, ⟨1374, "DU/2015/1844"⟩, ⟨1375, "DU/2016/68"⟩, ⟨1376, "DU/2016/996"⟩, ⟨1377, "DU/2012/855"⟩, ⟨1382, "DU/2015/1925"⟩, ⟨1383, "DU/2015/1925"⟩, ⟨1397, "DU/2015/978"⟩, ⟨1402, "DU/2015/978"⟩, ⟨1409, "DU/2015/978"⟩, ⟨1427, "DU/2000/1252"⟩, ⟨1436, "DU/2018/317"⟩, ⟨1453, "DU/2012/362"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_86

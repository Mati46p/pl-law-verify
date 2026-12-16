import PlLaw.Ext

/-! DU/2003/717: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_717
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/185" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2024/1940" => .obowiazujacy
  | "DU/2025/1668" => .obowiazujacy
  | "DU/2025/1847" => .obowiazujacy
  | "DU/2025/527" => .obowiazujacy
  | "DU/2025/680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2019/1696"⟩, ⟨31, "DU/2003/1612"⟩, ⟨35, "DU/2001/627"⟩, ⟨36, "DU/2001/627"⟩, ⟨38, "DU/1997/741"⟩, ⟨39, "DU/1989/163"⟩, ⟨47, "DU/1989/163"⟩, ⟨49, "DU/1997/741"⟩, ⟨62, "DU/2019/1696"⟩, ⟨64, "DU/2006/1658"⟩, ⟨67, "DU/1997/741"⟩, ⟨70, "DU/1991/444"⟩, ⟨72, "DU/2017/59"⟩, ⟨100, "DU/1991/131"⟩, ⟨109, "DU/2001/42"⟩, ⟨128, "DU/1983/173"⟩, ⟨150, "DU/2019/1696"⟩, ⟨158, "DU/2005/565"⟩, ⟨162, "DU/1984/24"⟩, ⟨169, "DU/2019/1696"⟩, ⟨213, "DU/1994/414"⟩, ⟨214, "DU/1994/414"⟩, ⟨228, "DU/2003/1568"⟩, ⟨240, "DU/2001/627"⟩, ⟨296, "DU/2010/489"⟩, ⟨296, "DU/1989/163"⟩, ⟨306, "DU/1989/163"⟩, ⟨307, "DU/2010/489"⟩, ⟨308, "DU/2010/489"⟩, ⟨312, "DU/1990/95"⟩, ⟨322, "DU/2011/981"⟩, ⟨324, "DU/2011/981"⟩, ⟨329, "DU/2001/627"⟩, ⟨331, "DU/2018/1089"⟩, ⟨357, "DU/2002/1112"⟩, ⟨398, "DU/1990/95"⟩, ⟨443, "DU/1999/412"⟩, ⟨451, "DU/2015/478"⟩, ⟨451, "DU/2024/1907"⟩, ⟨454, "DU/2010/489"⟩, ⟨469, "DU/2011/981"⟩, ⟨472, "DU/2001/627"⟩, ⟨503, "DU/2011/981"⟩, ⟨503, "DU/2018/1089"⟩, ⟨531, "DU/2003/1568"⟩, ⟨543, "DU/1960/168"⟩, ⟨543, "DU/2017/1566"⟩, ⟨558, "DU/2016/961"⟩, ⟨571, "DU/1989/163"⟩, ⟨572, "DU/2015/478"⟩, ⟨573, "DU/2010/675"⟩, ⟨576, "DU/1995/78"⟩, ⟨615, "DU/1989/163"⟩, ⟨618, "DU/2019/1696"⟩, ⟨618, "DU/2011/1243"⟩, ⟨634, "DU/1994/414"⟩, ⟨647, "DU/1991/24"⟩, ⟨647, "DU/2007/427"⟩, ⟨667, "DU/1997/741"⟩, ⟨669, "DU/2002/1112"⟩, ⟨719, "DU/1991/31"⟩, ⟨720, "DU/1991/31"⟩, ⟨723, "DU/1997/926"⟩, ⟨732, "DU/1960/168"⟩, ⟨756, "DU/2016/961"⟩, ⟨776, "DU/1990/95"⟩, ⟨787, "DU/2015/1777"⟩, ⟨801, "DU/1997/602"⟩, ⟨809, "DU/1964/93"⟩, ⟨819, "DU/1997/741"⟩, ⟨821, "DU/2015/1777"⟩, ⟨826, "DU/2002/1270"⟩, ⟨828, "DU/1997/741"⟩, ⟨830, "DU/1997/741"⟩, ⟨833, "DU/1997/741"⟩, ⟨876, "DU/2004/880"⟩, ⟨878, "DU/2004/880"⟩, ⟨879, "DU/2004/880"⟩, ⟨883, "DU/2004/880"⟩, ⟨910, "DU/2001/627"⟩, ⟨918, "DU/2006/1658"⟩, ⟨954, "DU/2011/981"⟩, ⟨955, "DU/2011/981"⟩, ⟨992, "DU/1994/414"⟩, ⟨1031, "DU/2008/1227"⟩, ⟨1033, "DU/1960/168"⟩, ⟨1035, "DU/1989/163"⟩, ⟨1035, "DU/1960/168"⟩, ⟨1038, "DU/1960/168"⟩, ⟨1040, "DU/1960/168"⟩, ⟨1041, "DU/1997/741"⟩, ⟨1047, "DU/2003/1568"⟩, ⟨1052, "DU/2011/981"⟩, ⟨1053, "DU/2011/981"⟩, ⟨1056, "DU/2011/981"⟩, ⟨1066, "DU/2017/1566"⟩, ⟨1067, "DU/2001/627"⟩, ⟨1068, "DU/2002/1112"⟩, ⟨1071, "DU/2018/1089"⟩, ⟨1072, "DU/1960/168"⟩, ⟨1074, "DU/2008/1227"⟩, ⟨1076, "DU/2017/1566"⟩, ⟨1094, "DU/1960/168"⟩, ⟨1095, "DU/1960/168"⟩, ⟨1114, "DU/2003/1568"⟩, ⟨1116, "DU/1989/163"⟩, ⟨1131, "DU/1994/414"⟩, ⟨1134, "DU/1994/414"⟩, ⟨1135, "DU/1994/414"⟩, ⟨1153, "DU/2015/1265"⟩, ⟨1167, "DU/2018/317"⟩, ⟨1171, "DU/2024/1907"⟩, ⟨1190, "DU/2015/1777"⟩, ⟨1205, "DU/1994/414"⟩, ⟨1206, "DU/2023/1597"⟩, ⟨1207, "DU/1994/414"⟩, ⟨1208, "DU/1994/414"⟩, ⟨1209, "DU/2023/1597"⟩, ⟨1217, "DU/1994/414"⟩, ⟨1220, "DU/1960/168"⟩, ⟨1221, "DU/1960/168"⟩, ⟨1223, "DU/2023/1597"⟩, ⟨1224, "DU/1960/168"⟩, ⟨1225, "DU/1960/168"⟩, ⟨1227, "DU/2023/1597"⟩, ⟨1236, "DU/2005/565"⟩, ⟨1243, "DU/1994/414"⟩, ⟨1245, "DU/1994/414"⟩, ⟨1246, "DU/1960/168"⟩, ⟨1250, "DU/2008/1227"⟩, ⟨1256, "DU/2010/489"⟩, ⟨1277, "DU/2010/489"⟩, ⟨1288, "DU/2010/489"⟩, ⟨1290, "DU/2010/489"⟩, ⟨1300, "DU/2015/1777"⟩, ⟨1302, "DU/2006/1658"⟩, ⟨1306, "DU/1989/163"⟩, ⟨1307, "DU/1989/163"⟩, ⟨1308, "DU/2015/1777"⟩, ⟨1319, "DU/2015/1777"⟩, ⟨1320, "DU/2006/1658"⟩, ⟨1321, "DU/2000/718"⟩, ⟨1347, "DU/2024/1940"⟩, ⟨1348, "DU/2025/1668"⟩, ⟨1351, "DU/2023/1688"⟩, ⟨1352, "DU/2025/527"⟩, ⟨1357, "DU/2024/1907"⟩, ⟨1371, "DU/2015/349"⟩, ⟨1378, "DU/2026/24"⟩, ⟨1393, "DU/2025/1847"⟩, ⟨1397, "DU/2025/680"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨107, "DU/1984/185"⟩, ⟨108, "DU/1994/415"⟩, ⟨1344, "DU/1994/415"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_717

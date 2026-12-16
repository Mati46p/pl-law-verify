import PlLaw.Ext

/-! DU/2004/593: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_593
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2529" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/1158" => .obowiazujacy
  | "DU/2025/1302" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2013/1650"⟩, ⟨17, "DU/2003/1176"⟩, ⟨18, "DU/2006/1043"⟩, ⟨20, "DU/2013/1650"⟩, ⟨21, "DU/2013/1650"⟩, ⟨22, "DU/2006/1043"⟩, ⟨28, "DU/2019/1818"⟩, ⟨30, "DU/1998/1118"⟩, ⟨34, "DU/2025/620"⟩, ⟨55, "DU/2013/1650"⟩, ⟨79, "DU/2025/620"⟩, ⟨80, "DU/2015/693"⟩, ⟨80, "DU/1991/75"⟩, ⟨80, "DU/1994/537"⟩, ⟨80, "DU/1996/395"⟩, ⟨80, "DU/2006/1824"⟩, ⟨82, "DU/2016/195"⟩, ⟨83, "DU/2007/1280"⟩, ⟨84, "DU/2018/2529"⟩, ⟨85, "DU/1996/492"⟩, ⟨86, "DU/2000/1118"⟩, ⟨88, "DU/2017/59"⟩, ⟨91, "DU/1997/348"⟩, ⟨92, "DU/2022/1"⟩, ⟨93, "DU/2022/1692"⟩, ⟨94, "DU/2022/1967"⟩, ⟨95, "DU/2022/2127"⟩, ⟨96, "DU/2024/859"⟩, ⟨97, "DU/2024/858"⟩, ⟨97, "DU/2025/1302"⟩, ⟨98, "DU/2019/1622"⟩, ⟨143, "DU/2025/620"⟩, ⟨154, "DU/1960/168"⟩, ⟨174, "DU/2019/1818"⟩, ⟨181, "DU/2019/1818"⟩, ⟨205, "DU/2019/1818"⟩, ⟨223, "DU/2003/1176"⟩, ⟨236, "DU/2013/1650"⟩, ⟨251, "DU/2013/1650"⟩, ⟨284, "DU/2013/1650"⟩, ⟨310, "DU/2003/873"⟩, ⟨314, "DU/2005/565"⟩, ⟨317, "DU/2005/565"⟩, ⟨319, "DU/1997/553"⟩, ⟨328, "DU/1997/553"⟩, ⟨329, "DU/2025/1158"⟩, ⟨353, "DU/2013/1650"⟩, ⟨354, "DU/2003/2255"⟩, ⟨355, "DU/2007/1378"⟩, ⟨357, "DU/2016/195"⟩, ⟨379, "DU/2003/873"⟩, ⟨386, "DU/2003/873"⟩, ⟨387, "DU/2009/100"⟩, ⟨408, "DU/2013/1650"⟩, ⟨490, "DU/2019/1818"⟩, ⟨530, "DU/2013/1650"⟩, ⟨598, "DU/2019/1818"⟩, ⟨601, "DU/2019/1818"⟩, ⟨603, "DU/2019/1818"⟩, ⟨604, "DU/2019/1818"⟩, ⟨623, "DU/2019/1818"⟩, ⟨673, "DU/2013/1650"⟩, ⟨677, "DU/2003/873"⟩, ⟨718, "DU/2003/873"⟩, ⟨731, "DU/2004/2135"⟩, ⟨732, "DU/2019/1818"⟩, ⟨761, "DU/2019/1818"⟩, ⟨910, "DU/2019/1818"⟩, ⟨926, "DU/1991/75"⟩, ⟨926, "DU/2015/693"⟩, ⟨936, "DU/2018/649"⟩, ⟨943, "DU/1994/414"⟩, ⟨1006, "DU/2003/1568"⟩, ⟨1150, "DU/2013/1650"⟩, ⟨1153, "DU/2013/1650"⟩, ⟨1154, "DU/2013/1650"⟩, ⟨1166, "DU/2013/1650"⟩, ⟨1167, "DU/2013/1650"⟩, ⟨1168, "DU/2013/1650"⟩, ⟨1171, "DU/2003/1176"⟩, ⟨1182, "DU/2004/2135"⟩, ⟨1237, "DU/2013/1650"⟩, ⟨1285, "DU/2003/1176"⟩, ⟨1294, "DU/2019/1818"⟩, ⟨1295, "DU/2019/1818"⟩, ⟨1307, "DU/2017/59"⟩, ⟨1307, "DU/2019/1818"⟩, ⟨1308, "DU/2025/620"⟩, ⟨1309, "DU/2019/1818"⟩, ⟨1330, "DU/2019/1818"⟩, ⟨1334, "DU/2003/2255"⟩, ⟨1335, "DU/2003/2255"⟩, ⟨1336, "DU/2016/195"⟩, ⟨1337, "DU/2014/567"⟩, ⟨1339, "DU/2024/858"⟩, ⟨1344, "DU/2019/1818"⟩, ⟨1345, "DU/2023/1429"⟩, ⟨1361, "DU/2026/26"⟩, ⟨1386, "DU/2019/1818"⟩, ⟨1388, "DU/2025/620"⟩, ⟨1389, "DU/2019/1818"⟩, ⟨1397, "DU/2019/1818"⟩, ⟨1399, "DU/2019/1818"⟩, ⟨1400, "DU/2019/1818"⟩, ⟨1401, "DU/2019/1818"⟩, ⟨1402, "DU/2019/1818"⟩, ⟨1405, "DU/2019/1818"⟩, ⟨1406, "DU/2019/1818"⟩, ⟨1408, "DU/2019/1818"⟩, ⟨1409, "DU/2019/1818"⟩, ⟨1420, "DU/2019/1818"⟩, ⟨1426, "DU/2019/1818"⟩, ⟨1431, "DU/2019/1818"⟩, ⟨1460, "DU/2009/1240"⟩, ⟨1461, "DU/2018/2192"⟩, ⟨1557, "DU/2019/1818"⟩, ⟨1559, "DU/1997/553"⟩, ⟨1560, "DU/2019/1818"⟩, ⟨1561, "DU/1997/553"⟩, ⟨1569, "DU/2019/1818"⟩, ⟨1571, "DU/2002/1679"⟩, ⟨1582, "DU/2016/65"⟩, ⟨1609, "DU/2008/1458"⟩, ⟨1623, "DU/2019/1818"⟩, ⟨1694, "DU/2019/1818"⟩, ⟨1697, "DU/2019/1818"⟩, ⟨1712, "DU/1960/168"⟩, ⟨1728, "DU/2009/1240"⟩, ⟨1729, "DU/2009/1240"⟩, ⟨1733, "DU/2014/1146"⟩, ⟨1740, "DU/2009/1240"⟩, ⟨1744, "DU/2014/1146"⟩, ⟨1747, "DU/2014/1146"⟩, ⟨1764, "DU/2014/1146"⟩, ⟨1780, "DU/2014/1146"⟩, ⟨1803, "DU/2009/1240"⟩, ⟨1804, "DU/2009/1240"⟩, ⟨1805, "DU/2009/1240"⟩, ⟨1809, "DU/2009/1240"⟩, ⟨1810, "DU/2022/1079"⟩, ⟨1817, "DU/2009/1240"⟩, ⟨1826, "DU/2022/1079"⟩, ⟨1830, "DU/2022/1079"⟩, ⟨1846, "DU/2016/1947"⟩, ⟨1853, "DU/2016/1947"⟩, ⟨1857, "DU/2022/1079"⟩, ⟨1871, "DU/2019/1818"⟩, ⟨1905, "DU/2024/1572"⟩, ⟨1915, "DU/2024/1572"⟩, ⟨1933, "DU/2026/203"⟩, ⟨1934, "DU/2025/1302"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1898, "DU/1990/506"⟩, ⟨1899, "DU/1990/506"⟩, ⟨1901, "DU/1990/506"⟩, ⟨1928, "DU/1990/506"⟩, ⟨1929, "DU/1990/506"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_593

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
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/1302" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/986" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2013/1650"⟩, ⟨18, "DU/2003/1176"⟩, ⟨19, "DU/2006/1043"⟩, ⟨21, "DU/2013/1650"⟩, ⟨22, "DU/2013/1650"⟩, ⟨23, "DU/2006/1043"⟩, ⟨29, "DU/2019/1818"⟩, ⟨31, "DU/1998/1118"⟩, ⟨35, "DU/2025/620"⟩, ⟨56, "DU/2013/1650"⟩, ⟨79, "DU/2025/620"⟩, ⟨80, "DU/2015/693"⟩, ⟨80, "DU/1991/75"⟩, ⟨80, "DU/1994/537"⟩, ⟨80, "DU/1996/395"⟩, ⟨80, "DU/2006/1824"⟩, ⟨82, "DU/2016/195"⟩, ⟨83, "DU/2007/1280"⟩, ⟨84, "DU/2018/2529"⟩, ⟨85, "DU/1996/492"⟩, ⟨86, "DU/2000/1118"⟩, ⟨88, "DU/2017/59"⟩, ⟨91, "DU/1997/348"⟩, ⟨92, "DU/2022/1"⟩, ⟨93, "DU/2022/1692"⟩, ⟨94, "DU/2022/1967"⟩, ⟨95, "DU/2022/2127"⟩, ⟨96, "DU/2024/859"⟩, ⟨97, "DU/2024/858"⟩, ⟨98, "DU/2025/1302"⟩, ⟨99, "DU/2019/1622"⟩, ⟨127, "DU/2013/1650"⟩, ⟨143, "DU/2025/620"⟩, ⟨154, "DU/1960/168"⟩, ⟨174, "DU/2019/1818"⟩, ⟨181, "DU/2026/986"⟩, ⟨182, "DU/2019/1818"⟩, ⟨206, "DU/2019/1818"⟩, ⟨225, "DU/2003/1176"⟩, ⟨239, "DU/2013/1650"⟩, ⟨254, "DU/2013/1650"⟩, ⟨287, "DU/2013/1650"⟩, ⟨313, "DU/2003/873"⟩, ⟨317, "DU/2005/565"⟩, ⟨319, "DU/2005/565"⟩, ⟨321, "DU/1997/553"⟩, ⟨330, "DU/1997/553"⟩, ⟨362, "DU/2013/1650"⟩, ⟨363, "DU/2003/2255"⟩, ⟨364, "DU/2007/1378"⟩, ⟨366, "DU/2016/195"⟩, ⟨388, "DU/2003/873"⟩, ⟨395, "DU/2003/873"⟩, ⟨396, "DU/2009/100"⟩, ⟨417, "DU/2013/1650"⟩, ⟨499, "DU/2019/1818"⟩, ⟨539, "DU/2013/1650"⟩, ⟨605, "DU/2019/1818"⟩, ⟨608, "DU/2019/1818"⟩, ⟨610, "DU/2019/1818"⟩, ⟨611, "DU/2019/1818"⟩, ⟨694, "DU/2013/1650"⟩, ⟨698, "DU/2003/873"⟩, ⟨739, "DU/2003/873"⟩, ⟨751, "DU/2004/2135"⟩, ⟨752, "DU/2019/1818"⟩, ⟨781, "DU/2019/1818"⟩, ⟨927, "DU/2019/1818"⟩, ⟨943, "DU/1991/75"⟩, ⟨943, "DU/2015/693"⟩, ⟨953, "DU/2018/649"⟩, ⟨960, "DU/1994/414"⟩, ⟨1022, "DU/2003/1568"⟩, ⟨1166, "DU/2013/1650"⟩, ⟨1168, "DU/2013/1650"⟩, ⟨1169, "DU/2013/1650"⟩, ⟨1181, "DU/2013/1650"⟩, ⟨1182, "DU/2013/1650"⟩, ⟨1183, "DU/2013/1650"⟩, ⟨1186, "DU/2003/1176"⟩, ⟨1197, "DU/2004/2135"⟩, ⟨1252, "DU/2013/1650"⟩, ⟨1283, "DU/2019/1818"⟩, ⟨1300, "DU/2003/1176"⟩, ⟨1309, "DU/2019/1818"⟩, ⟨1310, "DU/2019/1818"⟩, ⟨1322, "DU/2017/59"⟩, ⟨1322, "DU/2019/1818"⟩, ⟨1323, "DU/2025/620"⟩, ⟨1324, "DU/2019/1818"⟩, ⟨1345, "DU/2019/1818"⟩, ⟨1349, "DU/2003/2255"⟩, ⟨1350, "DU/2003/2255"⟩, ⟨1351, "DU/2016/195"⟩, ⟨1352, "DU/2014/567"⟩, ⟨1354, "DU/2024/858"⟩, ⟨1359, "DU/2019/1818"⟩, ⟨1402, "DU/2019/1818"⟩, ⟨1404, "DU/2025/620"⟩, ⟨1405, "DU/2019/1818"⟩, ⟨1413, "DU/2019/1818"⟩, ⟨1415, "DU/2019/1818"⟩, ⟨1416, "DU/2019/1818"⟩, ⟨1417, "DU/2019/1818"⟩, ⟨1418, "DU/2019/1818"⟩, ⟨1421, "DU/2019/1818"⟩, ⟨1422, "DU/2019/1818"⟩, ⟨1424, "DU/2019/1818"⟩, ⟨1425, "DU/2019/1818"⟩, ⟨1436, "DU/2019/1818"⟩, ⟨1441, "DU/2019/1818"⟩, ⟨1441, "DU/2026/986"⟩, ⟨1445, "DU/2019/1818"⟩, ⟨1450, "DU/2019/1818"⟩, ⟨1463, "DU/2026/986"⟩, ⟨1482, "DU/2009/1240"⟩, ⟨1483, "DU/2018/2192"⟩, ⟨1578, "DU/2019/1818"⟩, ⟨1580, "DU/1997/553"⟩, ⟨1581, "DU/2019/1818"⟩, ⟨1582, "DU/1997/553"⟩, ⟨1590, "DU/2019/1818"⟩, ⟨1592, "DU/2002/1679"⟩, ⟨1603, "DU/2016/65"⟩, ⟨1629, "DU/2008/1458"⟩, ⟨1643, "DU/2019/1818"⟩, ⟨1714, "DU/2019/1818"⟩, ⟨1717, "DU/2019/1818"⟩, ⟨1732, "DU/1960/168"⟩, ⟨1747, "DU/2009/1240"⟩, ⟨1748, "DU/2009/1240"⟩, ⟨1752, "DU/2014/1146"⟩, ⟨1759, "DU/2009/1240"⟩, ⟨1763, "DU/2014/1146"⟩, ⟨1766, "DU/2014/1146"⟩, ⟨1783, "DU/2014/1146"⟩, ⟨1799, "DU/2014/1146"⟩, ⟨1822, "DU/2009/1240"⟩, ⟨1823, "DU/2009/1240"⟩, ⟨1824, "DU/2009/1240"⟩, ⟨1828, "DU/2009/1240"⟩, ⟨1829, "DU/2022/1079"⟩, ⟨1836, "DU/2009/1240"⟩, ⟨1845, "DU/2022/1079"⟩, ⟨1849, "DU/2022/1079"⟩, ⟨1865, "DU/2016/1947"⟩, ⟨1872, "DU/2016/1947"⟩, ⟨1876, "DU/2022/1079"⟩, ⟨1890, "DU/2019/1818"⟩, ⟨1933, "DU/2024/1572"⟩, ⟨1945, "DU/2024/1572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1925, "DU/1990/506"⟩, ⟨1926, "DU/1990/506"⟩, ⟨1929, "DU/1990/506"⟩, ⟨1958, "DU/1990/506"⟩, ⟨1959, "DU/1990/506"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_593

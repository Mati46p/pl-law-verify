import PlLaw.Ext

/-! DU/2003/1176: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1176
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1688" => .obowiazujacy
  | "DU/2025/1794" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2013/1650"⟩, ⟨5, "DU/2013/1650"⟩, ⟨8, "DU/1990/461"⟩, ⟨18, "DU/2013/1650"⟩, ⟨32, "DU/1960/168"⟩, ⟨92, "DU/1960/168"⟩, ⟨94, "DU/1960/168"⟩, ⟨98, "DU/2007/1170"⟩, ⟨99, "DU/2013/1650"⟩, ⟨244, "DU/2012/1529"⟩, ⟨244, "DU/2002/1204"⟩, ⟨275, "DU/2013/1650"⟩, ⟨277, "DU/1990/462"⟩, ⟨304, "DU/1960/168"⟩, ⟨331, "DU/2025/621"⟩, ⟨338, "DU/2013/1650"⟩, ⟨421, "DU/1960/168"⟩, ⟨471, "DU/2013/1650"⟩, ⟨504, "DU/1960/168"⟩, ⟨506, "DU/1960/168"⟩, ⟨569, "DU/2004/593"⟩, ⟨572, "DU/1964/296"⟩, ⟨611, "DU/2008/1570"⟩, ⟨655, "DU/2013/1650"⟩, ⟨658, "DU/2004/593"⟩, ⟨686, "DU/2018/1668"⟩, ⟨687, "DU/1982/124"⟩, ⟨687, "DU/1982/145"⟩, ⟨731, "DU/1982/124"⟩, ⟨732, "DU/1974/141"⟩, ⟨784, "DU/2008/1570"⟩, ⟨785, "DU/2008/1570"⟩, ⟨798, "DU/2004/2135"⟩, ⟨810, "DU/2013/1650"⟩, ⟨822, "DU/2013/1650"⟩, ⟨883, "DU/2019/2019"⟩, ⟨884, "DU/2013/1650"⟩, ⟨889, "DU/1966/151"⟩, ⟨891, "DU/1998/1118"⟩, ⟨893, "DU/1959/62"⟩, ⟨900, "DU/2008/1570"⟩, ⟨976, "DU/2013/1650"⟩, ⟨984, "DU/2013/1650"⟩, ⟨999, "DU/2013/1650"⟩, ⟨1003, "DU/1997/555"⟩, ⟨1004, "DU/2013/1650"⟩, ⟨1008, "DU/2004/593"⟩, ⟨1063, "DU/1960/168"⟩, ⟨1113, "DU/1974/141"⟩, ⟨1204, "DU/2010/1427"⟩, ⟨1206, "DU/2010/1427"⟩, ⟨1232, "DU/2010/1427"⟩, ⟨1233, "DU/2010/1427"⟩, ⟨1240, "DU/2010/1427"⟩, ⟨1242, "DU/2005/565"⟩, ⟨1243, "DU/2005/565"⟩, ⟨1247, "DU/2010/1427"⟩, ⟨1249, "DU/2005/565"⟩, ⟨1264, "DU/2005/565"⟩, ⟨1266, "DU/2023/1234"⟩, ⟨1266, "DU/2005/565"⟩, ⟨1267, "DU/2010/1427"⟩, ⟨1269, "DU/2023/1234"⟩, ⟨1270, "DU/2010/1427"⟩, ⟨1274, "DU/2023/1234"⟩, ⟨1277, "DU/2023/1234"⟩, ⟨1282, "DU/2023/1234"⟩, ⟨1285, "DU/2010/1427"⟩, ⟨1290, "DU/2010/1427"⟩, ⟨1305, "DU/1997/776"⟩, ⟨1317, "DU/2019/2019"⟩, ⟨1323, "DU/2019/2019"⟩, ⟨1329, "DU/2003/873"⟩, ⟨1341, "DU/2002/1204"⟩, ⟨1352, "DU/1960/168"⟩, ⟨1352, "DU/1991/400"⟩, ⟨1353, "DU/1994/414"⟩, ⟨1355, "DU/2004/593"⟩, ⟨1367, "DU/2004/2135"⟩, ⟨1369, "DU/2006/1410"⟩, ⟨1375, "DU/2011/696"⟩, ⟨1375, "DU/2004/2135"⟩, ⟨1380, "DU/2001/733"⟩, ⟨1382, "DU/2001/733"⟩, ⟨1387, "DU/1964/59"⟩, ⟨1389, "DU/1964/59"⟩, ⟨1395, "DU/2004/593"⟩, ⟨1406, "DU/1964/296"⟩, ⟨1407, "DU/1964/59"⟩, ⟨1417, "DU/2011/887"⟩, ⟨1466, "DU/2003/2255"⟩, ⟨1467, "DU/2016/195"⟩, ⟨1478, "DU/2011/887"⟩, ⟨1479, "DU/2011/887"⟩, ⟨1480, "DU/2011/887"⟩, ⟨1481, "DU/2011/887"⟩, ⟨1482, "DU/2011/887"⟩, ⟨1484, "DU/2011/887"⟩, ⟨1488, "DU/2011/887"⟩, ⟨1492, "DU/2025/621"⟩, ⟨1493, "DU/2018/649"⟩, ⟨1568, "DU/2013/1650"⟩, ⟨1617, "DU/2003/1176"⟩, ⟨1617, "DU/2004/593"⟩, ⟨1621, "DU/1997/555"⟩, ⟨1621, "DU/2026/203"⟩, ⟨1621, "DU/2025/389"⟩, ⟨1623, "DU/2025/1794"⟩, ⟨1636, "DU/2025/621"⟩, ⟨1651, "DU/2025/619"⟩, ⟨1659, "DU/2024/1688"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1596, "DU/1997/739"⟩, ⟨1598, "DU/1997/739"⟩, ⟨1599, "DU/1997/739"⟩, ⟨1602, "DU/1997/739"⟩, ⟨1603, "DU/1997/739"⟩, ⟨1605, "DU/1997/739"⟩, ⟨1681, "DU/1990/506"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1176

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
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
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
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2013/1650"⟩, ⟨6, "DU/2013/1650"⟩, ⟨9, "DU/1990/461"⟩, ⟨20, "DU/2013/1650"⟩, ⟨38, "DU/1960/168"⟩, ⟨107, "DU/1960/168"⟩, ⟨109, "DU/1960/168"⟩, ⟨112, "DU/2007/1170"⟩, ⟨113, "DU/2013/1650"⟩, ⟨262, "DU/2012/1529"⟩, ⟨262, "DU/2002/1204"⟩, ⟨293, "DU/2013/1650"⟩, ⟨295, "DU/1990/462"⟩, ⟨323, "DU/1960/168"⟩, ⟨352, "DU/2025/621"⟩, ⟨353, "DU/2025/621"⟩, ⟨360, "DU/2013/1650"⟩, ⟨443, "DU/1960/168"⟩, ⟨493, "DU/2013/1650"⟩, ⟨529, "DU/1960/168"⟩, ⟨531, "DU/1960/168"⟩, ⟨595, "DU/2004/593"⟩, ⟨598, "DU/1964/296"⟩, ⟨641, "DU/2008/1570"⟩, ⟨684, "DU/2013/1650"⟩, ⟨687, "DU/2004/593"⟩, ⟨715, "DU/2018/1668"⟩, ⟨716, "DU/1982/124"⟩, ⟨716, "DU/1982/145"⟩, ⟨760, "DU/1982/124"⟩, ⟨761, "DU/1974/141"⟩, ⟨820, "DU/2008/1570"⟩, ⟨821, "DU/2008/1570"⟩, ⟨833, "DU/2004/2135"⟩, ⟨845, "DU/2013/1650"⟩, ⟨858, "DU/2013/1650"⟩, ⟨920, "DU/2019/2019"⟩, ⟨921, "DU/2013/1650"⟩, ⟨926, "DU/1966/151"⟩, ⟨928, "DU/1998/1118"⟩, ⟨930, "DU/1959/62"⟩, ⟨938, "DU/2008/1570"⟩, ⟨1015, "DU/2013/1650"⟩, ⟨1023, "DU/2013/1650"⟩, ⟨1038, "DU/2013/1650"⟩, ⟨1042, "DU/1997/555"⟩, ⟨1043, "DU/2013/1650"⟩, ⟨1047, "DU/2004/593"⟩, ⟨1102, "DU/1960/168"⟩, ⟨1152, "DU/1974/141"⟩, ⟨1242, "DU/2010/1427"⟩, ⟨1244, "DU/2010/1427"⟩, ⟨1270, "DU/2010/1427"⟩, ⟨1271, "DU/2010/1427"⟩, ⟨1278, "DU/2010/1427"⟩, ⟨1280, "DU/2005/565"⟩, ⟨1281, "DU/2005/565"⟩, ⟨1285, "DU/2010/1427"⟩, ⟨1287, "DU/2005/565"⟩, ⟨1302, "DU/2005/565"⟩, ⟨1304, "DU/2023/1234"⟩, ⟨1304, "DU/2005/565"⟩, ⟨1305, "DU/2010/1427"⟩, ⟨1307, "DU/2023/1234"⟩, ⟨1308, "DU/2010/1427"⟩, ⟨1312, "DU/2023/1234"⟩, ⟨1315, "DU/2023/1234"⟩, ⟨1320, "DU/2023/1234"⟩, ⟨1323, "DU/2010/1427"⟩, ⟨1327, "DU/2010/1427"⟩, ⟨1342, "DU/1997/776"⟩, ⟨1353, "DU/2019/2019"⟩, ⟨1359, "DU/2019/2019"⟩, ⟨1365, "DU/2003/873"⟩, ⟨1377, "DU/2002/1204"⟩, ⟨1388, "DU/1960/168"⟩, ⟨1388, "DU/1991/400"⟩, ⟨1389, "DU/1994/414"⟩, ⟨1391, "DU/2004/593"⟩, ⟨1402, "DU/2004/2135"⟩, ⟨1404, "DU/2006/1410"⟩, ⟨1411, "DU/2011/696"⟩, ⟨1411, "DU/2004/2135"⟩, ⟨1415, "DU/2001/733"⟩, ⟨1416, "DU/2001/733"⟩, ⟨1421, "DU/1964/59"⟩, ⟨1423, "DU/1964/59"⟩, ⟨1429, "DU/2004/593"⟩, ⟨1440, "DU/1964/296"⟩, ⟨1441, "DU/1964/59"⟩, ⟨1451, "DU/2011/887"⟩, ⟨1500, "DU/2003/2255"⟩, ⟨1501, "DU/2016/195"⟩, ⟨1512, "DU/2011/887"⟩, ⟨1513, "DU/2011/887"⟩, ⟨1514, "DU/2011/887"⟩, ⟨1515, "DU/2011/887"⟩, ⟨1516, "DU/2011/887"⟩, ⟨1517, "DU/2011/887"⟩, ⟨1519, "DU/2011/887"⟩, ⟨1523, "DU/2025/621"⟩, ⟨1524, "DU/2018/649"⟩, ⟨1599, "DU/2013/1650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1637, "DU/1997/739"⟩, ⟨1639, "DU/1997/739"⟩, ⟨1640, "DU/1997/739"⟩, ⟨1643, "DU/1997/739"⟩, ⟨1644, "DU/1997/739"⟩, ⟨1646, "DU/1997/739"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1176

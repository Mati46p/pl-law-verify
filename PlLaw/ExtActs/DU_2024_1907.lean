import PlLaw.Ext

/-! DU/2024/1907: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1907
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/1188" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/507" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/2731" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2007/590"⟩, ⟨45, "DU/2004/2135"⟩, ⟨54, "DU/2004/2135"⟩, ⟨58, "DU/2004/2135"⟩, ⟨61, "DU/2007/590"⟩, ⟨63, "DU/2007/590"⟩, ⟨63, "DU/2002/985"⟩, ⟨63, "DU/2002/1301"⟩, ⟨63, "DU/2022/655"⟩, ⟨64, "DU/2007/590"⟩, ⟨241, "DU/2007/590"⟩, ⟨246, "DU/2021/255"⟩, ⟨313, "DU/1991/351"⟩, ⟨332, "DU/2006/1410"⟩, ⟨333, "DU/2011/654"⟩, ⟨334, "DU/2004/2135"⟩, ⟨334, "DU/2022/2731"⟩, ⟨335, "DU/2011/1241"⟩, ⟨336, "DU/2011/1240"⟩, ⟨338, "DU/2003/1568"⟩, ⟨339, "DU/1997/539"⟩, ⟨340, "DU/1997/24"⟩, ⟨341, "DU/1991/493"⟩, ⟨342, "DU/1983/173"⟩, ⟨351, "DU/2016/64"⟩, ⟨352, "DU/2011/981"⟩, ⟨367, "DU/2003/873"⟩, ⟨383, "DU/1960/168"⟩, ⟨446, "DU/2001/1198"⟩, ⟨462, "DU/1991/351"⟩, ⟨464, "DU/2011/654"⟩, ⟨465, "DU/2006/1410"⟩, ⟨466, "DU/2011/657"⟩, ⟨467, "DU/1991/351"⟩, ⟨475, "DU/2005/565"⟩, ⟨512, "DU/2021/255"⟩, ⟨513, "DU/2007/590"⟩, ⟨547, "DU/2007/590"⟩, ⟨607, "DU/2010/1228"⟩, ⟨625, "DU/2022/655"⟩, ⟨639, "DU/2017/59"⟩, ⟨682, "DU/2010/1228"⟩, ⟨685, "DU/2010/1228"⟩, ⟨691, "DU/2007/590"⟩, ⟨706, "DU/2022/655"⟩, ⟨711, "DU/2007/590"⟩, ⟨712, "DU/2007/590"⟩, ⟨713, "DU/2007/590"⟩, ⟨735, "DU/2024/1221"⟩, ⟨736, "DU/2024/1221"⟩, ⟨785, "DU/2010/1228"⟩, ⟨818, "DU/2003/717"⟩, ⟨847, "DU/1991/400"⟩, ⟨861, "DU/1994/414"⟩, ⟨924, "DU/1997/553"⟩, ⟨956, "DU/2009/1240"⟩, ⟨959, "DU/1994/414"⟩, ⟨960, "DU/1991/400"⟩, ⟨961, "DU/1985/49"⟩, ⟨1008, "DU/1989/163"⟩, ⟨1018, "DU/2005/565"⟩, ⟨1032, "DU/2001/1198"⟩, ⟨1033, "DU/2010/1228"⟩, ⟨1047, "DU/1994/414"⟩, ⟨1053, "DU/2007/590"⟩, ⟨1060, "DU/2004/2135"⟩, ⟨1062, "DU/2002/1301"⟩, ⟨1087, "DU/1994/214"⟩, ⟨1090, "DU/1997/776"⟩, ⟨1100, "DU/1996/492"⟩, ⟨1146, "DU/2010/1228"⟩, ⟨1230, "DU/1991/24"⟩, ⟨1230, "DU/1998/1118"⟩, ⟨1230, "DU/1997/776"⟩, ⟨1320, "DU/2019/1214"⟩, ⟨1324, "DU/1997/553"⟩, ⟨1334, "DU/2002/1679"⟩, ⟨1351, "DU/2009/1240"⟩, ⟨1353, "DU/2003/873"⟩, ⟨1355, "DU/2017/1909"⟩, ⟨1355, "DU/2003/873"⟩, ⟨1369, "DU/2003/873"⟩, ⟨1378, "DU/2007/590"⟩, ⟨1383, "DU/2009/1240"⟩, ⟨1389, "DU/2013/1635"⟩, ⟨1391, "DU/2006/1410"⟩, ⟨1393, "DU/2022/655"⟩, ⟨1394, "DU/2000/1188"⟩, ⟨1395, "DU/2022/655"⟩, ⟨1396, "DU/2009/1240"⟩, ⟨1402, "DU/2009/1240"⟩, ⟨1422, "DU/2015/1322"⟩, ⟨1422, "DU/1994/591"⟩, ⟨1424, "DU/2019/2019"⟩, ⟨1425, "DU/2009/1240"⟩, ⟨1425, "DU/2019/2019"⟩, ⟨1429, "DU/2018/723"⟩, ⟨1431, "DU/1993/211"⟩, ⟨1449, "DU/1960/168"⟩, ⟨1470, "DU/1964/296"⟩, ⟨1482, "DU/2014/616"⟩, ⟨1482, "DU/2002/1673"⟩, ⟨1483, "DU/2002/1674"⟩, ⟨1491, "DU/1971/114"⟩, ⟨1492, "DU/1980/18"⟩, ⟨1493, "DU/1990/95"⟩, ⟨1496, "DU/1990/198"⟩, ⟨1497, "DU/1991/351"⟩, ⟨1508, "DU/1991/400"⟩, ⟨1517, "DU/1991/444"⟩, ⟨1520, "DU/1995/713"⟩, ⟨1523, "DU/1996/491"⟩, ⟨1524, "DU/1997/553"⟩, ⟨1525, "DU/1997/557"⟩, ⟨1526, "DU/1997/740"⟩, ⟨1529, "DU/1997/943"⟩, ⟨1532, "DU/1998/576"⟩, ⟨1535, "DU/1998/578"⟩, ⟨1538, "DU/2000/985"⟩, ⟨1539, "DU/2001/18"⟩, ⟨1540, "DU/2001/1070"⟩, ⟨1541, "DU/2002/1301"⟩, ⟨1544, "DU/2003/507"⟩, ⟨1549, "DU/2003/717"⟩, ⟨1552, "DU/2003/1568"⟩, ⟨1558, "DU/2007/590"⟩, ⟨1561, "DU/2009/206"⟩, ⟨1562, "DU/2009/1240"⟩, ⟨1563, "DU/2010/489"⟩, ⟨1564, "DU/2011/112"⟩, ⟨1571, "DU/2015/1322"⟩, ⟨1574, "DU/2021/255"⟩, ⟨1579, "DU/2021/2490"⟩, ⟨1589, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1553, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1907

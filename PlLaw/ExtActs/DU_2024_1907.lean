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
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2007/590"⟩, ⟨45, "DU/2004/2135"⟩, ⟨58, "DU/2004/2135"⟩, ⟨61, "DU/2007/590"⟩, ⟨63, "DU/2007/590"⟩, ⟨63, "DU/2002/985"⟩, ⟨63, "DU/2002/1301"⟩, ⟨63, "DU/2022/655"⟩, ⟨64, "DU/2007/590"⟩, ⟨243, "DU/2007/590"⟩, ⟨248, "DU/2021/255"⟩, ⟨316, "DU/1991/351"⟩, ⟨335, "DU/2006/1410"⟩, ⟨336, "DU/2011/654"⟩, ⟨337, "DU/2004/2135"⟩, ⟨337, "DU/2022/2731"⟩, ⟨338, "DU/2011/1241"⟩, ⟨339, "DU/2011/1240"⟩, ⟨341, "DU/2003/1568"⟩, ⟨342, "DU/1997/539"⟩, ⟨343, "DU/1997/24"⟩, ⟨344, "DU/1991/493"⟩, ⟨345, "DU/1983/173"⟩, ⟨354, "DU/2016/64"⟩, ⟨355, "DU/2011/981"⟩, ⟨370, "DU/2003/873"⟩, ⟨386, "DU/1960/168"⟩, ⟨449, "DU/2001/1198"⟩, ⟨466, "DU/2011/654"⟩, ⟨467, "DU/2006/1410"⟩, ⟨467, "DU/2011/657"⟩, ⟨468, "DU/1991/351"⟩, ⟨476, "DU/2005/565"⟩, ⟨514, "DU/2021/255"⟩, ⟨515, "DU/2007/590"⟩, ⟨549, "DU/2007/590"⟩, ⟨609, "DU/2010/1228"⟩, ⟨627, "DU/2022/655"⟩, ⟨641, "DU/2017/59"⟩, ⟨684, "DU/2010/1228"⟩, ⟨687, "DU/2010/1228"⟩, ⟨693, "DU/2007/590"⟩, ⟨708, "DU/2022/655"⟩, ⟨713, "DU/2007/590"⟩, ⟨714, "DU/2007/590"⟩, ⟨715, "DU/2007/590"⟩, ⟨738, "DU/2024/1221"⟩, ⟨788, "DU/2010/1228"⟩, ⟨821, "DU/2003/717"⟩, ⟨851, "DU/1991/400"⟩, ⟨865, "DU/1994/414"⟩, ⟨931, "DU/1997/553"⟩, ⟨963, "DU/2009/1240"⟩, ⟨966, "DU/1994/414"⟩, ⟨967, "DU/1991/400"⟩, ⟨968, "DU/1985/49"⟩, ⟨1016, "DU/1989/163"⟩, ⟨1026, "DU/2005/565"⟩, ⟨1040, "DU/2001/1198"⟩, ⟨1041, "DU/2010/1228"⟩, ⟨1055, "DU/1994/414"⟩, ⟨1061, "DU/2007/590"⟩, ⟨1068, "DU/2004/2135"⟩, ⟨1070, "DU/2002/1301"⟩, ⟨1094, "DU/1994/214"⟩, ⟨1097, "DU/1997/776"⟩, ⟨1107, "DU/1996/492"⟩, ⟨1153, "DU/2010/1228"⟩, ⟨1238, "DU/1991/24"⟩, ⟨1238, "DU/1998/1118"⟩, ⟨1238, "DU/1997/776"⟩, ⟨1328, "DU/2019/1214"⟩, ⟨1332, "DU/1997/553"⟩, ⟨1342, "DU/2002/1679"⟩, ⟨1359, "DU/2009/1240"⟩, ⟨1361, "DU/2003/873"⟩, ⟨1363, "DU/2017/1909"⟩, ⟨1363, "DU/2003/873"⟩, ⟨1377, "DU/2003/873"⟩, ⟨1386, "DU/2007/590"⟩, ⟨1391, "DU/2009/1240"⟩, ⟨1397, "DU/2013/1635"⟩, ⟨1399, "DU/2006/1410"⟩, ⟨1401, "DU/2022/655"⟩, ⟨1402, "DU/2000/1188"⟩, ⟨1403, "DU/2022/655"⟩, ⟨1404, "DU/2009/1240"⟩, ⟨1410, "DU/2009/1240"⟩, ⟨1430, "DU/2015/1322"⟩, ⟨1430, "DU/1994/591"⟩, ⟨1432, "DU/2019/2019"⟩, ⟨1433, "DU/2009/1240"⟩, ⟨1433, "DU/2019/2019"⟩, ⟨1437, "DU/2018/723"⟩, ⟨1439, "DU/1993/211"⟩, ⟨1457, "DU/1960/168"⟩, ⟨1478, "DU/1964/296"⟩, ⟨1490, "DU/2014/616"⟩, ⟨1490, "DU/2002/1673"⟩, ⟨1491, "DU/2002/1674"⟩, ⟨1499, "DU/1971/114"⟩, ⟨1500, "DU/1980/18"⟩, ⟨1501, "DU/1990/95"⟩, ⟨1502, "DU/2024/1907"⟩, ⟨1504, "DU/1990/198"⟩, ⟨1505, "DU/1991/351"⟩, ⟨1518, "DU/1991/400"⟩, ⟨1521, "DU/2024/1907"⟩, ⟨1523, "DU/2024/1907"⟩, ⟨1527, "DU/1991/444"⟩, ⟨1530, "DU/1995/713"⟩, ⟨1533, "DU/1996/491"⟩, ⟨1534, "DU/1997/553"⟩, ⟨1539, "DU/1997/557"⟩, ⟨1540, "DU/1997/740"⟩, ⟨1543, "DU/1997/943"⟩, ⟨1546, "DU/1998/576"⟩, ⟨1549, "DU/1998/578"⟩, ⟨1551, "DU/2024/1907"⟩, ⟨1552, "DU/2000/985"⟩, ⟨1553, "DU/2001/18"⟩, ⟨1554, "DU/2001/1070"⟩, ⟨1555, "DU/2002/1301"⟩, ⟨1560, "DU/2003/507"⟩, ⟨1565, "DU/2003/717"⟩, ⟨1568, "DU/2003/1568"⟩, ⟨1573, "DU/2024/1907"⟩, ⟨1574, "DU/2007/590"⟩, ⟨1577, "DU/2009/206"⟩, ⟨1578, "DU/2009/1240"⟩, ⟨1579, "DU/2010/489"⟩, ⟨1580, "DU/2011/112"⟩, ⟨1587, "DU/2015/1322"⟩, ⟨1590, "DU/2021/255"⟩, ⟨1595, "DU/2021/2490"⟩, ⟨1605, "DU/2022/655"⟩, ⟨1650, "DU/1971/114"⟩, ⟨1650, "DU/1990/198"⟩, ⟨1650, "DU/1991/400"⟩, ⟨1650, "DU/1997/553"⟩, ⟨1650, "DU/1998/576"⟩, ⟨1650, "DU/2001/1070"⟩, ⟨1650, "DU/2003/507"⟩, ⟨1650, "DU/2009/1240"⟩, ⟨1650, "DU/2021/255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1569, "DU/2004/1001"⟩, ⟨1650, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1907

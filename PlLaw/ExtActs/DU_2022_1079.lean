import PlLaw.Ext

/-! DU/2022/1079: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1079
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1491" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/694" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/131"⟩, ⟨1, "DU/1991/350"⟩, ⟨4, "DU/1992/86"⟩, ⟨9, "DU/1994/627"⟩, ⟨12, "DU/1997/484"⟩, ⟨12, "DU/2022/1079"⟩, ⟨13, "DU/1998/887"⟩, ⟨20, "DU/2000/1158"⟩, ⟨38, "DU/2001/44"⟩, ⟨43, "DU/2001/627"⟩, ⟨44, "DU/2003/873"⟩, ⟨48, "DU/2004/593"⟩, ⟨71, "DU/2002/1661"⟩, ⟨110, "DU/2004/2135"⟩, ⟨110, "DU/2004/1206"⟩, ⟨110, "DU/2006/1658"⟩, ⟨110, "DU/2014/1146"⟩, ⟨110, "DU/2022/1079"⟩, ⟨111, "DU/2006/1658"⟩, ⟨116, "DU/2022/1079"⟩, ⟨145, "DU/2004/1291"⟩, ⟨227, "DU/2015/1240"⟩, ⟨228, "DU/2003/873"⟩, ⟨261, "DU/2019/1572"⟩, ⟨264, "DU/2009/1240"⟩, ⟨283, "DU/2009/1240"⟩, ⟨288, "DU/2019/1572"⟩, ⟨309, "DU/2009/1240"⟩, ⟨330, "DU/1960/168"⟩, ⟨331, "DU/2009/1240"⟩, ⟨374, "DU/2011/1092"⟩, ⟨380, "DU/2011/1092"⟩, ⟨383, "DU/2016/1947"⟩, ⟨402, "DU/2016/1947"⟩, ⟨451, "DU/1960/168"⟩, ⟨452, "DU/2002/1270"⟩, ⟨510, "DU/1994/600"⟩, ⟨554, "DU/1960/168"⟩, ⟨555, "DU/2009/1240"⟩, ⟨557, "DU/2016/1947"⟩, ⟨564, "DU/2016/1947"⟩, ⟨566, "DU/2009/1240"⟩, ⟨573, "DU/2009/1240"⟩, ⟨574, "DU/2009/1240"⟩, ⟨580, "DU/2009/1240"⟩, ⟨587, "DU/2007/589"⟩, ⟨589, "DU/2018/2215"⟩, ⟨590, "DU/2008/634"⟩, ⟨591, "DU/2008/730"⟩, ⟨592, "DU/2009/100"⟩, ⟨595, "DU/2009/1240"⟩, ⟨647, "DU/2010/617"⟩, ⟨648, "DU/2010/616"⟩, ⟨654, "DU/2011/654"⟩, ⟨655, "DU/2015/1322"⟩, ⟨658, "DU/2016/1947"⟩, ⟨681, "DU/2017/59"⟩, ⟨686, "DU/2017/623"⟩, ⟨687, "DU/2017/1491"⟩, ⟨687, "DU/2014/1146"⟩, ⟨687, "DU/2022/1079"⟩, ⟨688, "DU/2017/1566"⟩, ⟨691, "DU/2018/1089"⟩, ⟨694, "DU/2018/1668"⟩, ⟨695, "DU/2018/2215"⟩, ⟨736, "DU/2019/1572"⟩, ⟨739, "DU/2006/1658"⟩, ⟨745, "DU/2005/1538"⟩, ⟨745, "DU/2004/1546"⟩, ⟨746, "DU/2019/1696"⟩, ⟨749, "DU/2019/2019"⟩, ⟨752, "DU/2020/694"⟩, ⟨756, "DU/2020/1378"⟩, ⟨757, "DU/2024/1717"⟩, ⟨757, "DU/2022/1079"⟩, ⟨761, "DU/2006/1658"⟩, ⟨762, "DU/2014/1146"⟩, ⟨770, "DU/2009/1240"⟩, ⟨782, "DU/2006/1658"⟩, ⟨790, "DU/2006/1658"⟩, ⟨800, "DU/2009/1240"⟩, ⟨801, "DU/2009/1240"⟩, ⟨803, "DU/2006/1658"⟩, ⟨807, "DU/2009/1240"⟩, ⟨808, "DU/2006/1658"⟩, ⟨816, "DU/2006/1658"⟩, ⟨837, "DU/2005/759"⟩, ⟨838, "DU/2015/1240"⟩, ⟨839, "DU/2003/873"⟩, ⟨857, "DU/2009/1240"⟩, ⟨863, "DU/2009/1240"⟩, ⟨864, "DU/2009/1240"⟩, ⟨865, "DU/2009/1240"⟩, ⟨874, "DU/2009/1240"⟩, ⟨875, "DU/2009/1240"⟩, ⟨878, "DU/2009/1240"⟩, ⟨879, "DU/2009/1240"⟩, ⟨920, "DU/1960/168"⟩, ⟨935, "DU/2005/759"⟩, ⟨936, "DU/2015/1240"⟩, ⟨937, "DU/2003/873"⟩, ⟨938, "DU/2003/873"⟩, ⟨939, "DU/2003/873"⟩, ⟨976, "DU/2016/1947"⟩, ⟨978, "DU/2006/1658"⟩, ⟨1036, "DU/1960/168"⟩, ⟨1082, "DU/2004/1291"⟩, ⟨1090, "DU/2006/1658"⟩, ⟨1091, "DU/2006/1658"⟩, ⟨1097, "DU/1997/484"⟩, ⟨1104, "DU/2006/1658"⟩, ⟨1114, "DU/2006/1658"⟩, ⟨1126, "DU/2006/1658"⟩, ⟨1134, "DU/1998/576"⟩, ⟨1137, "DU/1990/95"⟩, ⟨1137, "DU/2017/730"⟩, ⟨1137, "DU/1998/578"⟩, ⟨1141, "DU/1990/95"⟩, ⟨1143, "DU/1990/95"⟩, ⟨1157, "DU/2006/1658"⟩, ⟨1158, "DU/2006/1658"⟩, ⟨1161, "DU/2015/378"⟩, ⟨1166, "DU/1990/95"⟩, ⟨1175, "DU/1990/95"⟩, ⟨1178, "DU/2006/1658"⟩, ⟨1179, "DU/2006/1658"⟩, ⟨1184, "DU/2019/2019"⟩, ⟨1193, "DU/2019/2019"⟩, ⟨1251, "DU/2005/565"⟩, ⟨1257, "DU/2001/1198"⟩, ⟨1257, "DU/2008/1227"⟩, ⟨1258, "DU/2001/1198"⟩, ⟨1322, "DU/1960/168"⟩, ⟨1342, "DU/1960/168"⟩, ⟨1417, "DU/1960/168"⟩, ⟨1420, "DU/2002/1270"⟩, ⟨1450, "DU/2002/1270"⟩, ⟨1491, "DU/2009/1240"⟩, ⟨1495, "DU/1960/168"⟩, ⟨1504, "DU/2019/1696"⟩, ⟨1509, "DU/1998/887"⟩, ⟨1539, "DU/1997/926"⟩, ⟨1544, "DU/2014/1146"⟩, ⟨1567, "DU/2014/1146"⟩, ⟨1590, "DU/2024/1717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨49, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1079

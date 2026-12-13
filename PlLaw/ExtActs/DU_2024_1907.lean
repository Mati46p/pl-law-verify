import PlLaw.Ext

/-! DU/2024/1907: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1907
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1957/212" => .obowiazujacy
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
  | "DU/1992/175" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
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
  | "DU/2012/248" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/1897" => .uchylony
  | "DU/2017/1928" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/984" => .uchylony
  | "DU/2021/151" => .obowiazujacy
  | "DU/2021/1995" => .uchylony
  | "DU/2021/214" => .uchylony
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/2091" => .uchylony
  | "DU/2022/2189" => .uchylony
  | "DU/2022/2393" => .obowiazujacy
  | "DU/2022/2731" => .obowiazujacy
  | "DU/2022/385" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/1082" => .uchylony
  | "DU/2023/1154" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/122" => .uchylony
  | "DU/2023/1317" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/190" => .uchylony
  | "DU/2023/2015" => .obowiazujacy
  | "DU/2023/2119" => .uchylony
  | "DU/2023/2408" => .uchylony
  | "DU/2023/2465" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/714" => .obowiazujacy
  | "DU/2024/107" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1121" => .uchylony
  | "DU/2024/1130" => .uchylony
  | "DU/2024/1151" => .uchylony
  | "DU/2024/1165" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1228" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1277" => .uchylony
  | "DU/2024/1290" => .uchylony
  | "DU/2024/1292" => .obowiazujacy
  | "DU/2024/1370" => .uchylony
  | "DU/2024/1443" => .uchylony
  | "DU/2024/146" => .uchylony
  | "DU/2024/1465" => .uchylony
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1491" => .uchylony
  | "DU/2024/1494" => .obowiazujacy
  | "DU/2024/1530" => .uchylony
  | "DU/2024/155" => .uchylony
  | "DU/2024/1557" => .uchylony
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1568" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1593" => .obowiazujacy
  | "DU/2024/1598" => .uchylony
  | "DU/2024/1606" => .obowiazujacy
  | "DU/2024/1615" => .obowiazujacy
  | "DU/2024/1631" => .uchylony
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/1674" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/1692" => .obowiazujacy
  | "DU/2024/17" => .uchylony
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1756" => .obowiazujacy
  | "DU/2024/1761" => .obowiazujacy
  | "DU/2024/1773" => .obowiazujacy
  | "DU/2024/1782" => .obowiazujacy
  | "DU/2024/1824" => .obowiazujacy
  | "DU/2024/1847" => .obowiazujacy
  | "DU/2024/1863" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2024/1881" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2024/233" => .uchylony
  | "DU/2024/248" => .uchylony
  | "DU/2024/275" => .uchylony
  | "DU/2024/309" => .uchylony
  | "DU/2024/334" => .obowiazujacy
  | "DU/2024/416" => .obowiazujacy
  | "DU/2024/44" => .uchylony
  | "DU/2024/475" => .uchylony
  | "DU/2024/530" => .uchylony
  | "DU/2024/566" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/574" => .uchylony
  | "DU/2024/619" => .obowiazujacy
  | "DU/2024/632" => .uchylony
  | "DU/2024/652" => .uchylony
  | "DU/2024/706" => .uchylony
  | "DU/2024/721" => .obowiazujacy
  | "DU/2024/725" => .uchylony
  | "DU/2024/737" => .uchylony
  | "DU/2024/799" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/87" => .uchylony
  | "DU/2024/90" => .uchylony
  | "DU/2024/98" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1992/175"⟩, ⟨11, "DU/2015/1056"⟩, ⟨17, "DU/2024/834"⟩, ⟨17, "DU/2024/1222"⟩, ⟨17, "DU/2024/1473"⟩, ⟨17, "DU/2024/1572"⟩, ⟨17, "DU/2024/1907"⟩, ⟨17, "DU/2007/590"⟩, ⟨19, "DU/1957/212"⟩, ⟨19, "DU/2012/248"⟩, ⟨46, "DU/2024/858"⟩, ⟨46, "DU/2024/1222"⟩, ⟨46, "DU/2024/1593"⟩, ⟨46, "DU/2024/1615"⟩, ⟨46, "DU/2004/2135"⟩, ⟨55, "DU/2004/2135"⟩, ⟨59, "DU/2004/2135"⟩, ⟨62, "DU/2007/590"⟩, ⟨64, "DU/2024/1717"⟩, ⟨64, "DU/2017/1928"⟩, ⟨64, "DU/2024/1907"⟩, ⟨64, "DU/2007/590"⟩, ⟨64, "DU/2002/985"⟩, ⟨64, "DU/2002/1301"⟩, ⟨64, "DU/2022/655"⟩, ⟨65, "DU/2007/590"⟩, ⟨241, "DU/2007/590"⟩, ⟨246, "DU/2024/1907"⟩, ⟨246, "DU/2021/255"⟩, ⟨313, "DU/2024/1222"⟩, ⟨313, "DU/2024/1692"⟩, ⟨313, "DU/2024/1907"⟩, ⟨313, "DU/1991/351"⟩, ⟨331, "DU/2024/1222"⟩, ⟨331, "DU/2006/1410"⟩, ⟨332, "DU/2024/1897"⟩, ⟨332, "DU/2011/654"⟩, ⟨333, "DU/2024/1782"⟩, ⟨333, "DU/2022/2731"⟩, ⟨333, "DU/2024/1897"⟩, ⟨333, "DU/2004/2135"⟩, ⟨334, "DU/2023/1154"⟩, ⟨334, "DU/2011/1241"⟩, ⟨335, "DU/2023/714"⟩, ⟨335, "DU/2011/1240"⟩, ⟨337, "DU/2024/1292"⟩, ⟨337, "DU/2024/1907"⟩, ⟨337, "DU/2003/1568"⟩, ⟨338, "DU/2022/2393"⟩, ⟨338, "DU/1997/539"⟩, ⟨339, "DU/2022/385"⟩, ⟨339, "DU/1997/24"⟩, ⟨340, "DU/1991/493"⟩, ⟨341, "DU/1983/173"⟩, ⟨350, "DU/2024/1606"⟩, ⟨350, "DU/2016/64"⟩, ⟨351, "DU/2011/981"⟩, ⟨365, "DU/2024/1761"⟩, ⟨365, "DU/2003/873"⟩, ⟨381, "DU/1960/168"⟩, ⟨439, "DU/2022/902"⟩, ⟨439, "DU/2001/1198"⟩, ⟨455, "DU/1991/351"⟩, ⟨457, "DU/2011/654"⟩, ⟨458, "DU/2006/1410"⟩, ⟨459, "DU/2024/1897"⟩, ⟨459, "DU/2011/657"⟩, ⟨460, "DU/1991/351"⟩, ⟨468, "DU/2024/1717"⟩, ⟨468, "DU/2005/565"⟩, ⟨505, "DU/2021/255"⟩, ⟨507, "DU/2007/590"⟩, ⟨600, "DU/2024/1222"⟩, ⟨600, "DU/2010/1228"⟩, ⟨632, "DU/2024/854"⟩, ⟨632, "DU/2024/1562"⟩, ⟨632, "DU/2024/1635"⟩, ⟨632, "DU/2017/59"⟩, ⟨676, "DU/2010/1228"⟩, ⟨679, "DU/2010/1228"⟩, ⟨685, "DU/2007/590"⟩, ⟨700, "DU/2022/655"⟩, ⟨705, "DU/2007/590"⟩, ⟨706, "DU/2007/590"⟩, ⟨707, "DU/2007/590"⟩, ⟨729, "DU/2024/1221"⟩, ⟨730, "DU/2024/1221"⟩, ⟨775, "DU/2010/1228"⟩, ⟨806, "DU/2003/717"⟩, ⟨835, "DU/2024/1473"⟩, ⟨835, "DU/2024/1717"⟩, ⟨835, "DU/2024/1871"⟩, ⟨835, "DU/2024/1907"⟩, ⟨835, "DU/1991/400"⟩, ⟨842, "DU/2024/834"⟩, ⟨842, "DU/2024/1222"⟩, ⟨842, "DU/2024/1847"⟩, ⟨842, "DU/2024/1881"⟩, ⟨842, "DU/1994/414"⟩, ⟨873, "DU/2024/1228"⟩, ⟨873, "DU/2024/1907"⟩, ⟨873, "DU/1997/553"⟩, ⟨904, "DU/2024/1572"⟩, ⟨904, "DU/2024/1717"⟩, ⟨904, "DU/2024/1756"⟩, ⟨904, "DU/2024/1907"⟩, ⟨904, "DU/2009/1240"⟩, ⟨907, "DU/1994/414"⟩, ⟨908, "DU/1991/400"⟩, ⟨909, "DU/2024/416"⟩, ⟨909, "DU/1985/49"⟩, ⟨950, "DU/2024/1824"⟩, ⟨950, "DU/1989/163"⟩, ⟨960, "DU/2005/565"⟩, ⟨974, "DU/2001/1198"⟩, ⟨975, "DU/2010/1228"⟩, ⟨988, "DU/1994/414"⟩, ⟨995, "DU/2007/590"⟩, ⟨1002, "DU/2004/2135"⟩, ⟨1004, "DU/2002/1301"⟩, ⟨1029, "DU/2024/1243"⟩, ⟨1029, "DU/2024/1562"⟩, ⟨1029, "DU/2024/1871"⟩, ⟨1029, "DU/1994/214"⟩, ⟨1076, "DU/2010/1228"⟩, ⟨1077, "DU/2010/1228"⟩, ⟨1129, "DU/2024/1243"⟩, ⟨1129, "DU/2024/1674"⟩, ⟨1129, "DU/2024/1871"⟩, ⟨1129, "DU/2024/858"⟩, ⟨1129, "DU/2024/1089"⟩, ⟨1129, "DU/2024/1165"⟩, ⟨1129, "DU/2024/1494"⟩, ⟨1129, "DU/1991/24"⟩, ⟨1129, "DU/1998/1118"⟩, ⟨1129, "DU/1997/776"⟩, ⟨1200, "DU/1997/553"⟩, ⟨1210, "DU/2024/1773"⟩, ⟨1210, "DU/2002/1679"⟩, ⟨1223, "DU/2009/1240"⟩, ⟨1227, "DU/2007/590"⟩, ⟨1232, "DU/2009/1240"⟩, ⟨1239, "DU/2006/1410"⟩, ⟨1241, "DU/2022/655"⟩, ⟨1242, "DU/2021/151"⟩, ⟨1242, "DU/2000/1188"⟩, ⟨1243, "DU/2022/655"⟩, ⟨1244, "DU/2009/1240"⟩, ⟨1259, "DU/2024/1907"⟩, ⟨1259, "DU/2023/295"⟩, ⟨1259, "DU/2023/1598"⟩, ⟨1259, "DU/2024/619"⟩, ⟨1259, "DU/2024/1685"⟩, ⟨1259, "DU/2024/1863"⟩, ⟨1259, "DU/2015/1322"⟩, ⟨1259, "DU/1994/591"⟩, ⟨1269, "DU/1960/168"⟩, ⟨1290, "DU/2024/1841"⟩, ⟨1290, "DU/1964/296"⟩, ⟨1302, "DU/2023/2015"⟩, ⟨1302, "DU/2024/1243"⟩, ⟨1302, "DU/2014/616"⟩, ⟨1302, "DU/2002/1673"⟩, ⟨1303, "DU/2024/1243"⟩, ⟨1303, "DU/2002/1674"⟩, ⟨1312, "DU/1971/114"⟩, ⟨1313, "DU/1980/18"⟩, ⟨1314, "DU/2024/1572"⟩, ⟨1314, "DU/1990/95"⟩, ⟨1317, "DU/1990/198"⟩, ⟨1318, "DU/2024/1222"⟩, ⟨1318, "DU/2024/1692"⟩, ⟨1318, "DU/1991/351"⟩, ⟨1328, "DU/2024/1473"⟩, ⟨1328, "DU/2024/1717"⟩, ⟨1328, "DU/2024/1871"⟩, ⟨1328, "DU/1991/400"⟩, ⟨1337, "DU/2024/1473"⟩, ⟨1337, "DU/1991/444"⟩, ⟨1340, "DU/1995/713"⟩, ⟨1343, "DU/2024/1222"⟩, ⟨1343, "DU/1996/491"⟩, ⟨1344, "DU/2024/1228"⟩, ⟨1344, "DU/1997/553"⟩, ⟨1345, "DU/1997/557"⟩, ⟨1346, "DU/1997/740"⟩, ⟨1349, "DU/1997/943"⟩, ⟨1352, "DU/1998/576"⟩, ⟨1355, "DU/1998/578"⟩, ⟨1358, "DU/2000/985"⟩, ⟨1359, "DU/2024/1897"⟩, ⟨1359, "DU/2001/18"⟩, ⟨1360, "DU/2024/334"⟩, ⟨1360, "DU/2001/1070"⟩, ⟨1361, "DU/2002/1301"⟩, ⟨1364, "DU/2003/507"⟩, ⟨1369, "DU/2003/717"⟩, ⟨1372, "DU/2024/1292"⟩, ⟨1372, "DU/2003/1568"⟩, ⟨1378, "DU/2024/834"⟩, ⟨1378, "DU/2024/1222"⟩, ⟨1378, "DU/2024/1473"⟩, ⟨1378, "DU/2024/1572"⟩, ⟨1378, "DU/2007/590"⟩, ⟨1381, "DU/2009/206"⟩, ⟨1382, "DU/2024/1572"⟩, ⟨1382, "DU/2024/1717"⟩, ⟨1382, "DU/2024/1756"⟩, ⟨1382, "DU/2009/1240"⟩, ⟨1383, "DU/2010/489"⟩, ⟨1384, "DU/2024/721"⟩, ⟨1384, "DU/2024/1572"⟩, ⟨1384, "DU/2011/112"⟩, ⟨1391, "DU/2015/1322"⟩, ⟨1394, "DU/2021/255"⟩, ⟨1399, "DU/2024/1692"⟩, ⟨1399, "DU/2021/2490"⟩, ⟨1409, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2023/122"⟩, ⟨46, "DU/2024/146"⟩, ⟨64, "DU/2017/1897"⟩, ⟨64, "DU/2022/2091"⟩, ⟨64, "DU/2024/248"⟩, ⟨246, "DU/2024/1598"⟩, ⟨313, "DU/2024/275"⟩, ⟨331, "DU/2024/652"⟩, ⟨332, "DU/2024/799"⟩, ⟨340, "DU/2024/87"⟩, ⟨341, "DU/2020/164"⟩, ⟨351, "DU/2024/1290"⟩, ⟨365, "DU/2024/1491"⟩, ⟨381, "DU/2024/572"⟩, ⟨459, "DU/2023/2465"⟩, ⟨468, "DU/2024/1557"⟩, ⟨600, "DU/2024/632"⟩, ⟨632, "DU/2024/737"⟩, ⟨806, "DU/2024/1130"⟩, ⟨835, "DU/2024/1443"⟩, ⟨842, "DU/2024/725"⟩, ⟨873, "DU/2024/17"⟩, ⟨904, "DU/2024/1530"⟩, ⟨950, "DU/2024/1151"⟩, ⟨1029, "DU/2024/1121"⟩, ⟨1129, "DU/2024/90"⟩, ⟨1129, "DU/2024/1631"⟩, ⟨1129, "DU/2024/44"⟩, ⟨1259, "DU/2024/98"⟩, ⟨1259, "DU/2023/120"⟩, ⟨1290, "DU/2024/1568"⟩, ⟨1302, "DU/2022/2189"⟩, ⟨1303, "DU/2020/984"⟩, ⟨1312, "DU/2023/2119"⟩, ⟨1313, "DU/2024/155"⟩, ⟨1314, "DU/2024/1465"⟩, ⟨1318, "DU/2024/275"⟩, ⟨1328, "DU/2024/1443"⟩, ⟨1337, "DU/2024/530"⟩, ⟨1340, "DU/2023/1082"⟩, ⟨1343, "DU/2024/309"⟩, ⟨1344, "DU/2024/17"⟩, ⟨1345, "DU/2024/706"⟩, ⟨1346, "DU/2021/1995"⟩, ⟨1349, "DU/2024/1370"⟩, ⟨1352, "DU/2024/566"⟩, ⟨1355, "DU/2024/107"⟩, ⟨1358, "DU/2023/1317"⟩, ⟨1359, "DU/2024/1277"⟩, ⟨1361, "DU/2022/2091"⟩, ⟨1364, "DU/2024/574"⟩, ⟨1369, "DU/2024/1130"⟩, ⟨1373, "DU/2024/475"⟩, ⟨1373, "DU/2004/1001"⟩, ⟨1378, "DU/2023/122"⟩, ⟨1381, "DU/2023/190"⟩, ⟨1382, "DU/2024/1530"⟩, ⟨1383, "DU/2021/214"⟩, ⟨1384, "DU/2023/2408"⟩, ⟨1391, "DU/2024/98"⟩, ⟨1394, "DU/2024/1598"⟩, ⟨1399, "DU/2024/233"⟩, ⟨1409, "DU/2024/248"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1907

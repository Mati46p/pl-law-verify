import PlLaw.Ext

/-! DU/1991/350: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_350
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/879" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/852" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2007/1367" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1052" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2009/741" => .obowiazujacy
  | "DU/2009/964" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/362" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/932" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2015/21" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2017/1530" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2303" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2529" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2020/1428" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/2463" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1130" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/1302" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | "DU/2025/368" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1995/702"⟩, ⟨14, "DU/2006/1353"⟩, ⟨15, "DU/2016/1206"⟩, ⟨16, "DU/1964/59"⟩, ⟨17, "DU/2018/1629"⟩, ⟨18, "DU/2015/478"⟩, ⟨57, "DU/1994/591"⟩, ⟨59, "DU/1964/93"⟩, ⟨61, "DU/1997/926"⟩, ⟨67, "DU/1997/776"⟩, ⟨71, "DU/2005/1538"⟩, ⟨73, "DU/2005/1538"⟩, ⟨75, "DU/2004/1546"⟩, ⟨76, "DU/1998/930"⟩, ⟨77, "DU/2003/873"⟩, ⟨78, "DU/2004/535"⟩, ⟨79, "DU/2009/100"⟩, ⟨80, "DU/2008/1459"⟩, ⟨81, "DU/1994/414"⟩, ⟨104, "DU/2008/1507"⟩, ⟨105, "DU/1991/24"⟩, ⟨109, "DU/2005/1538"⟩, ⟨125, "DU/1992/86"⟩, ⟨126, "DU/2018/723"⟩, ⟨132, "DU/2001/508"⟩, ⟨138, "DU/2015/978"⟩, ⟨141, "DU/2018/1668"⟩, ⟨142, "DU/2018/1668"⟩, ⟨143, "DU/2018/1668"⟩, ⟨144, "DU/2017/59"⟩, ⟨144, "DU/2017/2203"⟩, ⟨145, "DU/2018/647"⟩, ⟨149, "DU/2018/2215"⟩, ⟨150, "DU/2013/403"⟩, ⟨151, "DU/2015/1569"⟩, ⟨161, "DU/2023/326"⟩, ⟨162, "DU/2023/1843"⟩, ⟨198, "DU/2003/1268"⟩, ⟨199, "DU/2016/195"⟩, ⟨213, "DU/2006/1353"⟩, ⟨235, "DU/1995/702"⟩, ⟨321, "DU/2005/1538"⟩, ⟨348, "DU/2018/317"⟩, ⟨357, "DU/2023/658"⟩, ⟨399, "DU/2006/1353"⟩, ⟨436, "DU/2015/478"⟩, ⟨438, "DU/1997/348"⟩, ⟨445, "DU/2013/888"⟩, ⟨446, "DU/2025/620"⟩, ⟨446, "DU/2002/1679"⟩, ⟨518, "DU/2018/646"⟩, ⟨547, "DU/2005/1538"⟩, ⟨559, "DU/2000/1037"⟩, ⟨567, "DU/2004/1546"⟩, ⟨586, "DU/2022/24"⟩, ⟨588, "DU/2018/646"⟩, ⟨589, "DU/2018/646"⟩, ⟨590, "DU/2018/646"⟩, ⟨601, "DU/2023/326"⟩, ⟨614, "DU/1974/141"⟩, ⟨626, "DU/1964/93"⟩, ⟨626, "DU/1964/296"⟩, ⟨628, "DU/2004/1843"⟩, ⟨632, "DU/2008/1570"⟩, ⟨633, "DU/2023/605"⟩, ⟨634, "DU/2009/417"⟩, ⟨645, "DU/1991/24"⟩, ⟨646, "DU/2016/1860"⟩, ⟨649, "DU/2023/1429"⟩, ⟨650, "DU/2024/858"⟩, ⟨662, "DU/1997/602"⟩, ⟨687, "DU/2004/879"⟩, ⟨688, "DU/2004/879"⟩, ⟨692, "DU/2011/887"⟩, ⟨694, "DU/1991/75"⟩, ⟨695, "DU/2006/1824"⟩, ⟨696, "DU/2015/693"⟩, ⟨697, "DU/2018/2529"⟩, ⟨705, "DU/1991/75"⟩, ⟨707, "DU/2003/1568"⟩, ⟨708, "DU/1997/24"⟩, ⟨708, "DU/1991/493"⟩, ⟨709, "DU/1997/539"⟩, ⟨711, "DU/2001/906"⟩, ⟨712, "DU/2001/906"⟩, ⟨713, "DU/2001/906"⟩, ⟨714, "DU/2018/1089"⟩, ⟨715, "DU/2018/1089"⟩, ⟨719, "DU/2005/1418"⟩, ⟨731, "DU/2018/1668"⟩, ⟨732, "DU/2017/1530"⟩, ⟨734, "DU/2010/619"⟩, ⟨736, "DU/2017/2303"⟩, ⟨740, "DU/2022/2463"⟩, ⟨743, "DU/2017/59"⟩, ⟨745, "DU/2010/857"⟩, ⟨750, "DU/1996/395"⟩, ⟨751, "DU/2020/1428"⟩, ⟨761, "DU/2025/368"⟩, ⟨762, "DU/2008/634"⟩, ⟨765, "DU/2023/1130"⟩, ⟨768, "DU/1995/433"⟩, ⟨776, "DU/1996/776"⟩, ⟨809, "DU/2005/852"⟩, ⟨810, "DU/1998/887"⟩, ⟨812, "DU/2018/1668"⟩, ⟨814, "DU/1994/537"⟩, ⟨815, "DU/1994/600"⟩, ⟨816, "DU/2018/1162"⟩, ⟨837, "DU/2010/523"⟩, ⟨843, "DU/1964/59"⟩, ⟨847, "DU/1990/179"⟩, ⟨847, "DU/1990/462"⟩, ⟨847, "DU/1991/400"⟩, ⟨847, "DU/2002/676"⟩, ⟨847, "DU/2006/710"⟩, ⟨847, "DU/2006/708"⟩, ⟨847, "DU/2010/523"⟩, ⟨847, "DU/2016/1947"⟩, ⟨847, "DU/2018/138"⟩, ⟨847, "DU/2018/729"⟩, ⟨847, "DU/2022/655"⟩, ⟨847, "DU/1999/636"⟩, ⟨858, "DU/1997/738"⟩, ⟨858, "DU/2015/21"⟩, ⟨868, "DU/2011/1203"⟩, ⟨870, "DU/1990/179"⟩, ⟨870, "DU/1998/1117"⟩, ⟨870, "DU/2002/676"⟩, ⟨870, "DU/2018/138"⟩, ⟨880, "DU/1997/348"⟩, ⟨887, "DU/2009/1240"⟩, ⟨889, "DU/1974/117"⟩, ⟨898, "DU/1997/681"⟩, ⟨898, "DU/2025/620"⟩, ⟨905, "DU/2025/620"⟩, ⟨907, "DU/1996/350"⟩, ⟨909, "DU/2005/1539"⟩, ⟨910, "DU/2005/1538"⟩, ⟨925, "DU/2025/620"⟩, ⟨930, "DU/2025/620"⟩, ⟨931, "DU/2025/620"⟩, ⟨932, "DU/2019/1818"⟩, ⟨938, "DU/1997/741"⟩, ⟨939, "DU/2025/620"⟩, ⟨942, "DU/2006/1354"⟩, ⟨951, "DU/2001/627"⟩, ⟨958, "DU/2005/1538"⟩, ⟨962, "DU/1995/654"⟩, ⟨968, "DU/2009/741"⟩, ⟨969, "DU/2009/964"⟩, ⟨971, "DU/2009/1240"⟩, ⟨972, "DU/2013/1304"⟩, ⟨973, "DU/2013/1304"⟩, ⟨975, "DU/2014/1863"⟩, ⟨978, "DU/2015/1925"⟩, ⟨980, "DU/1991/24"⟩, ⟨981, "DU/2018/1540"⟩, ⟨987, "DU/2014/932"⟩, ⟨988, "DU/1996/492"⟩, ⟨989, "DU/2017/2303"⟩, ⟨993, "DU/2009/1052"⟩, ⟨994, "DU/2017/59"⟩, ⟨995, "DU/1999/636"⟩, ⟨997, "DU/2016/831"⟩, ⟨998, "DU/1997/152"⟩, ⟨999, "DU/1998/887"⟩, ⟨999, "DU/2025/620"⟩, ⟨1004, "DU/1999/636"⟩, ⟨1010, "DU/1999/636"⟩, ⟨1012, "DU/1999/636"⟩, ⟨1012, "DU/1998/887"⟩, ⟨1013, "DU/1991/24"⟩, ⟨1014, "DU/1994/36"⟩, ⟨1015, "DU/1994/214"⟩, ⟨1016, "DU/1998/1118"⟩, ⟨1018, "DU/2001/1070"⟩, ⟨1019, "DU/2023/658"⟩, ⟨1019, "DU/2025/1795"⟩, ⟨1020, "DU/2021/2133"⟩, ⟨1021, "DU/2021/2133"⟩, ⟨1023, "DU/1983/207"⟩, ⟨1024, "DU/2023/326"⟩, ⟨1026, "DU/2023/1114"⟩, ⟨1027, "DU/2023/1114"⟩, ⟨1027, "DU/1998/887"⟩, ⟨1027, "DU/2018/2192"⟩, ⟨1113, "DU/2020/2320"⟩, ⟨1115, "DU/2015/1569"⟩, ⟨1116, "DU/2015/1569"⟩, ⟨1127, "DU/2015/1569"⟩, ⟨1128, "DU/2015/1569"⟩, ⟨1129, "DU/2015/1569"⟩, ⟨1133, "DU/2015/1569"⟩, ⟨1135, "DU/2015/1569"⟩, ⟨1169, "DU/1983/207"⟩, ⟨1170, "DU/1983/207"⟩, ⟨1171, "DU/2023/326"⟩, ⟨1172, "DU/2023/326"⟩, ⟨1176, "DU/2013/888"⟩, ⟨1192, "DU/2005/1538"⟩, ⟨1260, "DU/2018/646"⟩, ⟨1261, "DU/2006/1353"⟩, ⟨1275, "DU/1998/887"⟩, ⟨1292, "DU/2006/1353"⟩, ⟨1315, "DU/1994/83"⟩, ⟨1345, "DU/2001/508"⟩, ⟨1458, "DU/2016/1206"⟩, ⟨1484, "DU/2018/646"⟩, ⟨1491, "DU/2025/620"⟩, ⟨1524, "DU/2006/1353"⟩, ⟨1568, "DU/2016/1206"⟩, ⟨1574, "DU/2018/646"⟩, ⟨1578, "DU/2018/646"⟩, ⟨1586, "DU/2006/1353"⟩, ⟨1607, "DU/2018/317"⟩, ⟨1608, "DU/1997/602"⟩, ⟨1609, "DU/1997/602"⟩, ⟨1624, "DU/2009/1052"⟩, ⟨1634, "DU/2001/639"⟩, ⟨1635, "DU/2005/202"⟩, ⟨1636, "DU/2015/1688"⟩, ⟨1637, "DU/2009/666"⟩, ⟨1638, "DU/2013/888"⟩, ⟨1638, "DU/2015/1916"⟩, ⟨1639, "DU/1982/230"⟩, ⟨1641, "DU/1997/926"⟩, ⟨1709, "DU/2009/1052"⟩, ⟨1710, "DU/1998/887"⟩, ⟨1712, "DU/2025/620"⟩, ⟨1713, "DU/1998/887"⟩, ⟨1715, "DU/2015/1844"⟩, ⟨1719, "DU/2004/2135"⟩, ⟨1725, "DU/1997/553"⟩, ⟨1740, "DU/2015/978"⟩, ⟨1747, "DU/2004/1546"⟩, ⟨1756, "DU/2018/317"⟩, ⟨1764, "DU/2012/362"⟩, ⟨1766, "DU/1964/93"⟩, ⟨1849, "DU/2019/2200"⟩, ⟨1973, "DU/2019/2019"⟩, ⟨1974, "DU/2000/983"⟩, ⟨1977, "DU/2003/2221"⟩, ⟨2020, "DU/2018/646"⟩, ⟨2023, "DU/2018/646"⟩, ⟨2028, "DU/2018/646"⟩, ⟨2163, "DU/2005/1538"⟩, ⟨2177, "DU/2007/1367"⟩, ⟨2183, "DU/2004/1546"⟩, ⟨2188, "DU/2006/1353"⟩, ⟨2190, "DU/1995/702"⟩, ⟨2292, "DU/2005/565"⟩, ⟨2301, "DU/1998/887"⟩, ⟨2320, "DU/2017/59"⟩, ⟨2321, "DU/2021/1551"⟩, ⟨2354, "DU/2011/696"⟩, ⟨2367, "DU/2001/1381"⟩, ⟨2386, "DU/1983/207"⟩, ⟨2386, "DU/2003/1268"⟩, ⟨2386, "DU/1997/348"⟩, ⟨2386, "DU/2022/1692"⟩, ⟨2386, "DU/2022/1967"⟩, ⟨2386, "DU/2022/2127"⟩, ⟨2386, "DU/2022/2687"⟩, ⟨2386, "DU/2024/859"⟩, ⟨2386, "DU/2025/1302"⟩, ⟨2415, "DU/1998/887"⟩, ⟨2416, "DU/1998/887"⟩, ⟨2419, "DU/2018/1668"⟩, ⟨2429, "DU/2008/730"⟩, ⟨2434, "DU/2018/646"⟩, ⟨2440, "DU/2018/646"⟩, ⟨2451, "DU/2004/1291"⟩, ⟨2454, "DU/2018/1668"⟩, ⟨2458, "DU/2018/646"⟩, ⟨2468, "DU/2018/646"⟩, ⟨2550, "DU/1991/493"⟩, ⟨2554, "DU/2010/857"⟩, ⟨2556, "DU/2009/504"⟩, ⟨2563, "DU/2018/1668"⟩, ⟨2564, "DU/2018/1669"⟩, ⟨2565, "DU/2018/1668"⟩, ⟨2567, "DU/2018/1668"⟩, ⟨2604, "DU/1983/207"⟩, ⟨2605, "DU/2003/1568"⟩, ⟨2606, "DU/2003/1568"⟩, ⟨2607, "DU/2003/1568"⟩, ⟨2608, "DU/2003/1568"⟩, ⟨2617, "DU/2009/1240"⟩, ⟨2636, "DU/2011/1175"⟩, ⟨2637, "DU/2011/1175"⟩, ⟨2652, "DU/2018/646"⟩, ⟨2656, "DU/2002/1679"⟩, ⟨2739, "DU/1964/93"⟩, ⟨2750, "DU/2004/2135"⟩, ⟨2806, "DU/2004/1205"⟩, ⟨2811, "DU/1983/207"⟩, ⟨2839, "DU/1998/887"⟩, ⟨2843, "DU/1998/887"⟩, ⟨2853, "DU/1998/1118"⟩, ⟨2900, "DU/2005/1538"⟩, ⟨2925, "DU/2004/2135"⟩, ⟨2932, "DU/1998/887"⟩, ⟨2953, "DU/2003/1300"⟩, ⟨3089, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1787, "DU/1991/253"⟩, ⟨2805, "DU/2001/804"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_350

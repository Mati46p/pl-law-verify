import PlLaw.Ext

/-! DU/2020/568: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_568
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1320" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/1571" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1155" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2151" => .uchylony
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/1378" => .uchylony
  | "DU/2018/1431" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1074" => .obowiazujacy
  | "DU/2019/1077" => .uchylony
  | "DU/2019/1115" => .uchylony
  | "DU/2019/1124" => .uchylony
  | "DU/2019/1171" => .uchylony
  | "DU/2019/1180" => .obowiazujacy
  | "DU/2019/1211" => .obowiazujacy
  | "DU/2019/1238" => .obowiazujacy
  | "DU/2019/1248" => .obowiazujacy
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1402" => .uchylony
  | "DU/2019/1421" => .uchylony
  | "DU/2019/1427" => .uchylony
  | "DU/2019/1433" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1504" => .obowiazujacy
  | "DU/2019/1520" => .obowiazujacy
  | "DU/2019/1527" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/1608" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1635" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1716" => .obowiazujacy
  | "DU/2019/1751" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/1810" => .uchylony
  | "DU/2019/1950" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2128" => .obowiazujacy
  | "DU/2019/2167" => .uchylony
  | "DU/2019/2170" => .obowiazujacy
  | "DU/2019/2199" => .uchylony
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2019/238" => .uchylony
  | "DU/2019/2550" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2019/43" => .uchylony
  | "DU/2019/50" => .obowiazujacy
  | "DU/2019/505" => .uchylony
  | "DU/2019/548" => .uchylony
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/645" => .uchylony
  | "DU/2019/667" => .uchylony
  | "DU/2019/684" => .uchylony
  | "DU/2019/701" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/755" => .uchylony
  | "DU/2019/768" => .uchylony
  | "DU/2019/821" => .uchylony
  | "DU/2019/865" => .uchylony
  | "DU/2019/869" => .uchylony
  | "DU/2019/900" => .uchylony
  | "DU/2019/945" => .uchylony
  | "DU/2020/106" => .uchylony
  | "DU/2020/110" => .uchylony
  | "DU/2020/122" => .uchylony
  | "DU/2020/139" => .uchylony
  | "DU/2020/140" => .uchylony
  | "DU/2020/179" => .obowiazujacy
  | "DU/2020/180" => .uchylony
  | "DU/2020/19" => .uchylony
  | "DU/2020/190" => .obowiazujacy
  | "DU/2020/252" => .obowiazujacy
  | "DU/2020/261" => .uchylony
  | "DU/2020/266" => .uchylony
  | "DU/2020/268" => .uchylony
  | "DU/2020/275" => .uchylony
  | "DU/2020/278" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/285" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/30" => .uchylony
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/326" => .uchylony
  | "DU/2020/346" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/396" => .uchylony
  | "DU/2020/413" => .obowiazujacy
  | "DU/2020/426" => .uchylony
  | "DU/2020/523" => .uchylony
  | "DU/2020/53" => .uchylony
  | "DU/2020/532" => .uchylony
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/60" => .obowiazujacy
  | "DU/2020/72" => .uchylony
  | "DU/2020/89" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨0, "DU/2020/567"⟩, ⟨28, "DU/2019/1238"⟩, ⟨28, "DU/1971/114"⟩, ⟨29, "DU/1982/210"⟩, ⟨35, "DU/1991/350"⟩, ⟨36, "DU/1991/464"⟩, ⟨37, "DU/1992/86"⟩, ⟨38, "DU/1994/388"⟩, ⟨39, "DU/2019/1572"⟩, ⟨39, "DU/2020/284"⟩, ⟨39, "DU/1994/398"⟩, ⟨54, "DU/2019/1495"⟩, ⟨54, "DU/2019/1571"⟩, ⟨54, "DU/2019/1655"⟩, ⟨54, "DU/2019/1680"⟩, ⟨54, "DU/1994/591"⟩, ⟨55, "DU/1996/492"⟩, ⟨56, "DU/1997/348"⟩, ⟨57, "DU/1997/484"⟩, ⟨65, "DU/2019/2128"⟩, ⟨65, "DU/1997/553"⟩, ⟨68, "DU/2020/413"⟩, ⟨68, "DU/1997/555"⟩, ⟨72, "DU/1997/557"⟩, ⟨75, "DU/2020/284"⟩, ⟨75, "DU/1997/602"⟩, ⟨78, "DU/1997/776"⟩, ⟨96, "DU/1997/777"⟩, ⟨97, "DU/2020/374"⟩, ⟨97, "DU/1997/884"⟩, ⟨98, "DU/1997/926"⟩, ⟨102, "DU/1997/938"⟩, ⟨105, "DU/2020/321"⟩, ⟨105, "DU/1998/887"⟩, ⟨110, "DU/2019/1495"⟩, ⟨110, "DU/2019/1649"⟩, ⟨110, "DU/2019/2200"⟩, ⟨110, "DU/2020/179"⟩, ⟨110, "DU/1998/930"⟩, ⟨111, "DU/2020/252"⟩, ⟨111, "DU/1998/1118"⟩, ⟨118, "DU/2019/1590"⟩, ⟨118, "DU/2020/60"⟩, ⟨118, "DU/1999/636"⟩, ⟨119, "DU/1999/930"⟩, ⟨120, "DU/2019/1543"⟩, ⟨120, "DU/2019/1655"⟩, ⟨120, "DU/2019/1798"⟩, ⟨120, "DU/2019/2217"⟩, ⟨120, "DU/2020/288"⟩, ⟨120, "DU/2000/1037"⟩, ⟨134, "DU/2000/1321"⟩, ⟨135, "DU/2020/285"⟩, ⟨135, "DU/2001/636"⟩, ⟨136, "DU/2020/374"⟩, ⟨139, "DU/2020/190"⟩, ⟨139, "DU/2002/1269"⟩, ⟨140, "DU/2004/535"⟩, ⟨145, "DU/2005/565"⟩, ⟨148, "DU/2005/1111"⟩, ⟨151, "DU/2020/284"⟩, ⟨151, "DU/2020/288"⟩, ⟨151, "DU/2005/1538"⟩, ⟨152, "DU/2020/284"⟩, ⟨152, "DU/2006/1119"⟩, ⟨153, "DU/2008/730"⟩, ⟨167, "DU/2019/1622"⟩, ⟨167, "DU/2019/1649"⟩, ⟨167, "DU/2019/2020"⟩, ⟨167, "DU/2020/284"⟩, ⟨167, "DU/2020/374"⟩, ⟨167, "DU/2009/1240"⟩, ⟨170, "DU/2019/1608"⟩, ⟨170, "DU/2019/1635"⟩, ⟨170, "DU/2019/2020"⟩, ⟨170, "DU/2010/523"⟩, ⟨171, "DU/2019/1504"⟩, ⟨171, "DU/2011/112"⟩, ⟨206, "DU/2011/235"⟩, ⟨207, "DU/2013/21"⟩, ⟨210, "DU/2013/1635"⟩, ⟨211, "DU/2018/1544"⟩, ⟨211, "DU/2019/60"⟩, ⟨211, "DU/2019/730"⟩, ⟨211, "DU/2019/1572"⟩, ⟨211, "DU/2019/2020"⟩, ⟨211, "DU/2014/1146"⟩, ⟨212, "DU/2015/478"⟩, ⟨224, "DU/2015/1240"⟩, ⟨225, "DU/2019/2497"⟩, ⟨225, "DU/2016/1155"⟩, ⟨229, "DU/2019/730"⟩, ⟨229, "DU/2019/1520"⟩, ⟨229, "DU/2019/1556"⟩, ⟨229, "DU/2019/2200"⟩, ⟨229, "DU/2019/2550"⟩, ⟨229, "DU/2016/1947"⟩, ⟨236, "DU/2019/1571"⟩, ⟨236, "DU/2019/2217"⟩, ⟨236, "DU/2019/2200"⟩, ⟨236, "DU/2017/1089"⟩, ⟨237, "DU/2017/2361"⟩, ⟨238, "DU/2019/1495"⟩, ⟨238, "DU/2019/1527"⟩, ⟨238, "DU/2019/1716"⟩, ⟨238, "DU/2020/284"⟩, ⟨238, "DU/2018/317"⟩, ⟨239, "DU/2019/1520"⟩, ⟨239, "DU/2019/1655"⟩, ⟨239, "DU/2019/1798"⟩, ⟨239, "DU/2019/2088"⟩, ⟨239, "DU/2018/723"⟩, ⟨240, "DU/2018/1716"⟩, ⟨241, "DU/2018/2215"⟩, ⟨241, "DU/2019/1074"⟩, ⟨241, "DU/2019/1572"⟩, ⟨242, "DU/2019/50"⟩, ⟨250, "DU/2019/1180"⟩, ⟨251, "DU/2019/1211"⟩, ⟨255, "DU/2019/1520"⟩, ⟨263, "DU/2019/1532"⟩, ⟨268, "DU/2019/1556"⟩, ⟨274, "DU/2019/1579"⟩, ⟨275, "DU/2019/1495"⟩, ⟨278, "DU/2019/1751"⟩, ⟨278, "DU/2019/2200"⟩, ⟨290, "DU/2020/190"⟩, ⟨294, "DU/2019/1248"⟩, ⟨294, "DU/2019/1696"⟩, ⟨294, "DU/2019/2170"⟩, ⟨294, "DU/2020/284"⟩, ⟨294, "DU/1997/943"⟩, ⟨297, "DU/2009/1240"⟩, ⟨298, "DU/2009/1240"⟩, ⟨308, "DU/2009/1240"⟩, ⟨311, "DU/2009/1240"⟩, ⟨312, "DU/2009/1240"⟩, ⟨316, "DU/2009/1240"⟩, ⟨316, "DU/2020/374"⟩, ⟨317, "DU/2009/1240"⟩, ⟨318, "DU/2009/1240"⟩, ⟨320, "DU/2009/1240"⟩, ⟨342, "DU/2009/1240"⟩, ⟨348, "DU/1997/484"⟩, ⟨353, "DU/1994/627"⟩, ⟨360, "DU/2009/1240"⟩, ⟨364, "DU/2020/374"⟩, ⟨377, "DU/1997/484"⟩, ⟨380, "DU/1997/484"⟩, ⟨382, "DU/1994/627"⟩, ⟨399, "DU/2020/374"⟩, ⟨441, "DU/2020/374"⟩, ⟨442, "DU/1997/776"⟩, ⟨443, "DU/2020/374"⟩, ⟨446, "DU/2020/284"⟩, ⟨446, "DU/2015/478"⟩, ⟨447, "DU/2015/478"⟩, ⟨448, "DU/2015/1240"⟩, ⟨450, "DU/2019/1495"⟩, ⟨450, "DU/2019/1527"⟩, ⟨450, "DU/2019/1716"⟩, ⟨450, "DU/2020/284"⟩, ⟨450, "DU/2018/317"⟩, ⟨451, "DU/2018/317"⟩, ⟨452, "DU/2018/317"⟩, ⟨453, "DU/2019/1572"⟩, ⟨453, "DU/2020/284"⟩, ⟨453, "DU/1994/398"⟩, ⟨454, "DU/2019/1571"⟩, ⟨454, "DU/2019/2200"⟩, ⟨454, "DU/2019/2217"⟩, ⟨454, "DU/2017/1089"⟩, ⟨455, "DU/2019/1590"⟩, ⟨455, "DU/1999/636"⟩, ⟨457, "DU/1982/210"⟩, ⟨457, "DU/1994/388"⟩, ⟨458, "DU/2020/413"⟩, ⟨458, "DU/1997/555"⟩, ⟨459, "DU/1997/557"⟩, ⟨461, "DU/1997/776"⟩, ⟨462, "DU/1997/776"⟩, ⟨463, "DU/1997/776"⟩, ⟨465, "DU/1997/776"⟩, ⟨465, "DU/2004/535"⟩, ⟨480, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/2019/821"⟩, ⟨29, "DU/2020/275"⟩, ⟨35, "DU/2019/1387"⟩, ⟨36, "DU/2020/396"⟩, ⟨37, "DU/2019/865"⟩, ⟨38, "DU/2020/532"⟩, ⟨39, "DU/2018/1378"⟩, ⟨54, "DU/2019/351"⟩, ⟨55, "DU/2019/1171"⟩, ⟨56, "DU/2019/755"⟩, ⟨57, "DU/2020/122"⟩, ⟨65, "DU/2019/1950"⟩, ⟨68, "DU/2020/30"⟩, ⟨72, "DU/2020/523"⟩, ⟨75, "DU/2020/110"⟩, ⟨78, "DU/2020/426"⟩, ⟨96, "DU/2017/2151"⟩, ⟨97, "DU/2019/238"⟩, ⟨98, "DU/2019/900"⟩, ⟨102, "DU/2019/1810"⟩, ⟨105, "DU/2020/266"⟩, ⟨110, "DU/2019/43"⟩, ⟨111, "DU/2020/53"⟩, ⟨118, "DU/2019/645"⟩, ⟨119, "DU/2020/19"⟩, ⟨120, "DU/2019/505"⟩, ⟨134, "DU/2019/667"⟩, ⟨135, "DU/2020/140"⟩, ⟨136, "DU/2001/1320"⟩, ⟨136, "DU/2002/1571"⟩, ⟨139, "DU/2019/2167"⟩, ⟨140, "DU/2020/106"⟩, ⟨145, "DU/2020/346"⟩, ⟨148, "DU/2019/2199"⟩, ⟨151, "DU/2020/89"⟩, ⟨152, "DU/2020/180"⟩, ⟨153, "DU/2019/1402"⟩, ⟨167, "DU/2019/869"⟩, ⟨170, "DU/2019/1427"⟩, ⟨171, "DU/2019/684"⟩, ⟨206, "DU/2020/326"⟩, ⟨207, "DU/2019/701"⟩, ⟨210, "DU/2019/1077"⟩, ⟨211, "DU/2018/1431"⟩, ⟨212, "DU/2020/261"⟩, ⟨212, "DU/2020/268"⟩, ⟨224, "DU/2018/2232"⟩, ⟨225, "DU/2019/1433"⟩, ⟨229, "DU/2019/768"⟩, ⟨236, "DU/2019/1421"⟩, ⟨237, "DU/2019/548"⟩, ⟨238, "DU/2019/1124"⟩, ⟨239, "DU/2019/1115"⟩, ⟨240, "DU/2020/139"⟩, ⟨294, "DU/2019/945"⟩, ⟨297, "DU/2019/869"⟩, ⟨348, "DU/2020/122"⟩, ⟨353, "DU/2020/72"⟩, ⟨353, "DU/2020/278"⟩, ⟨446, "DU/2020/261"⟩, ⟨448, "DU/2018/2232"⟩, ⟨450, "DU/2019/1124"⟩, ⟨453, "DU/2018/1378"⟩, ⟨454, "DU/2019/1421"⟩, ⟨455, "DU/2019/645"⟩, ⟨457, "DU/2020/275"⟩, ⟨457, "DU/2020/532"⟩, ⟨458, "DU/2020/30"⟩, ⟨459, "DU/2020/523"⟩, ⟨461, "DU/2020/426"⟩, ⟨465, "DU/2020/106"⟩, ⟨480, "DU/2020/346"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_568

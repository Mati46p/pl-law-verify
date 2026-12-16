import PlLaw.Ext

/-! DU/2018/1669: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1669
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/266" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/200" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/762" => .obowiazujacy
  | "DU/1999/884" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/440" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1088" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1451" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/677" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/760" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2001/785" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/533" => .obowiazujacy
  | "DU/2003/534" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1962" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2414" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/95" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/491" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/755" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/1110" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1474" => .uchylony
  | "DU/2009/157" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2011/168" => .obowiazujacy
  | "DU/2011/408" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1533" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/932" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2015/249" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2169" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/64" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1530" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2017/919" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1668"⟩, ⟨1, "DU/1959/62"⟩, ⟨1, "DU/1982/124"⟩, ⟨1, "DU/1984/268"⟩, ⟨1, "DU/1989/163"⟩, ⟨1, "DU/1991/31"⟩, ⟨1, "DU/1991/350"⟩, ⟨1, "DU/1991/425"⟩, ⟨1, "DU/1994/83"⟩, ⟨1, "DU/1997/24"⟩, ⟨1, "DU/1997/593"⟩, ⟨1, "DU/1997/943"⟩, ⟨1, "DU/1999/762"⟩, ⟨1, "DU/1999/999"⟩, ⟨1, "DU/2001/18"⟩, ⟨1, "DU/2001/509"⟩, ⟨1, "DU/2001/761"⟩, ⟨1, "DU/2001/811"⟩, ⟨1, "DU/2001/1070"⟩, ⟨1, "DU/2001/1381"⟩, ⟨1, "DU/2002/1673"⟩, ⟨1, "DU/2003/534"⟩, ⟨1, "DU/2003/1268"⟩, ⟨1, "DU/2003/2255"⟩, ⟨1, "DU/2004/1206"⟩, ⟨1, "DU/2004/2414"⟩, ⟨1, "DU/2005/114"⟩, ⟨1, "DU/2005/1485"⟩, ⟨1, "DU/2006/709"⟩, ⟨1, "DU/2006/1200"⟩, ⟨1, "DU/2006/1354"⟩, ⟨1, "DU/2006/1635"⟩, ⟨1, "DU/2007/1280"⟩, ⟨1, "DU/2008/730"⟩, ⟨1, "DU/2008/1227"⟩, ⟨1, "DU/2008/1458"⟩, ⟨1, "DU/2009/157"⟩, ⟨1, "DU/2010/617"⟩, ⟨1, "DU/2010/1228"⟩, ⟨1, "DU/2011/654"⟩, ⟨1, "DU/2011/1385"⟩, ⟨1, "DU/2013/1304"⟩, ⟨1, "DU/2014/1533"⟩, ⟨1, "DU/2015/478"⟩, ⟨1, "DU/2015/1994"⟩, ⟨1, "DU/2016/177"⟩, ⟨1, "DU/2016/1920"⟩, ⟨1, "DU/2016/2259"⟩, ⟨1, "DU/2017/919"⟩, ⟨1, "DU/2017/1530"⟩, ⟨13, "DU/1959/62"⟩, ⟨20, "DU/1982/124"⟩, ⟨21, "DU/1982/145"⟩, ⟨22, "DU/1982/230"⟩, ⟨23, "DU/1984/268"⟩, ⟨24, "DU/1985/60"⟩, ⟨27, "DU/1989/154"⟩, ⟨28, "DU/1989/163"⟩, ⟨31, "DU/2018/1668"⟩, ⟨33, "DU/1990/179"⟩, ⟨36, "DU/1991/27"⟩, ⟨40, "DU/1991/31"⟩, ⟨41, "DU/1991/91"⟩, ⟨42, "DU/1991/179"⟩, ⟨50, "DU/1991/266"⟩, ⟨51, "DU/1991/350"⟩, ⟨66, "DU/1991/351"⟩, ⟨67, "DU/2018/1668"⟩, ⟨68, "DU/2018/1668"⟩, ⟨69, "DU/1991/400"⟩, ⟨79, "DU/2018/1668"⟩, ⟨80, "DU/1991/425"⟩, ⟨81, "DU/2018/1668"⟩, ⟨82, "DU/2018/1668"⟩, ⟨84, "DU/1991/444"⟩, ⟨87, "DU/1992/86"⟩, ⟨91, "DU/2018/1668"⟩, ⟨95, "DU/1993/200"⟩, ⟨96, "DU/1994/83"⟩, ⟨100, "DU/1994/163"⟩, ⟨101, "DU/1994/414"⟩, ⟨105, "DU/1994/600"⟩, ⟨106, "DU/1995/439"⟩, ⟨107, "DU/1996/475"⟩, ⟨112, "DU/1996/492"⟩, ⟨112, "DU/2018/1668"⟩, ⟨113, "DU/1997/24"⟩, ⟨114, "DU/1997/152"⟩, ⟨117, "DU/2018/1668"⟩, ⟨123, "DU/2018/1668"⟩, ⟨126, "DU/1997/602"⟩, ⟨129, "DU/1997/539"⟩, ⟨132, "DU/1997/593"⟩, ⟨137, "DU/1997/741"⟩, ⟨138, "DU/1997/740"⟩, ⟨142, "DU/1997/943"⟩, ⟨148, "DU/1998/887"⟩, ⟨155, "DU/1964/93"⟩, ⟨162, "DU/1999/636"⟩, ⟨164, "DU/1999/884"⟩, ⟨165, "DU/1999/999"⟩, ⟨187, "DU/2000/440"⟩, ⟨188, "DU/2000/1118"⟩, ⟨189, "DU/2000/1158"⟩, ⟨194, "DU/2001/18"⟩, ⟨195, "DU/2018/1668"⟩, ⟨199, "DU/2001/42"⟩, ⟨203, "DU/2001/509"⟩, ⟨204, "DU/2001/636"⟩, ⟨206, "DU/2018/1668"⟩, ⟨207, "DU/2001/677"⟩, ⟨209, "DU/2001/760"⟩, ⟨210, "DU/2001/761"⟩, ⟨211, "DU/2001/785"⟩, ⟨212, "DU/2001/763"⟩, ⟨214, "DU/2001/811"⟩, ⟨226, "DU/2001/1088"⟩, ⟨227, "DU/2001/1070"⟩, ⟨246, "DU/2001/1198"⟩, ⟨247, "DU/2001/1381"⟩, ⟨256, "DU/2011/657"⟩, ⟨264, "DU/2001/1451"⟩, ⟨267, "DU/2002/676"⟩, ⟨272, "DU/2002/1007"⟩, ⟨272, "DU/2018/1668"⟩, ⟨273, "DU/2002/1673"⟩, ⟨277, "DU/2002/1682"⟩, ⟨278, "DU/2003/533"⟩, ⟨281, "DU/2003/534"⟩, ⟨284, "DU/2003/1176"⟩, ⟨284, "DU/2018/1668"⟩, ⟨285, "DU/2003/1268"⟩, ⟨286, "DU/2003/1568"⟩, ⟨287, "DU/2003/1612"⟩, ⟨288, "DU/2003/2255"⟩, ⟨297, "DU/2004/95"⟩, ⟨299, "DU/2004/535"⟩, ⟨300, "DU/2004/622"⟩, ⟨307, "DU/2004/1206"⟩, ⟨307, "DU/2018/1668"⟩, ⟨308, "DU/2004/1962"⟩, ⟨309, "DU/2004/2135"⟩, ⟨314, "DU/2018/1668"⟩, ⟨324, "DU/2004/2414"⟩, ⟨325, "DU/2004/2702"⟩, ⟨326, "DU/2005/114"⟩, ⟨327, "DU/2005/565"⟩, ⟨331, "DU/2018/1668"⟩, ⟨333, "DU/2005/755"⟩, ⟨334, "DU/2005/1411"⟩, ⟨336, "DU/2010/618"⟩, ⟨337, "DU/2005/1485"⟩, ⟨337, "DU/2018/1668"⟩, ⟨338, "DU/2005/1538"⟩, ⟨339, "DU/2006/708"⟩, ⟨345, "DU/2006/709"⟩, ⟨346, "DU/2006/710"⟩, ⟨349, "DU/2006/1200"⟩, ⟨349, "DU/2018/1668"⟩, ⟨356, "DU/2006/1410"⟩, ⟨361, "DU/2006/1354"⟩, ⟨361, "DU/1991/425"⟩, ⟨361, "DU/2018/1668"⟩, ⟨362, "DU/2006/1592"⟩, ⟨369, "DU/2006/1635"⟩, ⟨370, "DU/2018/1668"⟩, ⟨371, "DU/2018/1668"⟩, ⟨372, "DU/2006/1658"⟩, ⟨372, "DU/2015/1240"⟩, ⟨372, "DU/2018/1668"⟩, ⟨373, "DU/2007/331"⟩, ⟨376, "DU/2007/1280"⟩, ⟨376, "DU/2018/1668"⟩, ⟨377, "DU/2007/1378"⟩, ⟨383, "DU/2008/634"⟩, ⟨386, "DU/2008/730"⟩, ⟨390, "DU/2008/1110"⟩, ⟨391, "DU/2008/1227"⟩, ⟨394, "DU/2009/419"⟩, ⟨395, "DU/2008/1458"⟩, ⟨396, "DU/2011/168"⟩, ⟨398, "DU/2018/1668"⟩, ⟨399, "DU/2008/1570"⟩, ⟨400, "DU/2009/157"⟩, ⟨401, "DU/2018/1668"⟩, ⟨408, "DU/2009/1070"⟩, ⟨411, "DU/2009/1240"⟩, ⟨417, "DU/2009/1708"⟩, ⟨422, "DU/2010/523"⟩, ⟨441, "DU/2010/616"⟩, ⟨490, "DU/2018/1668"⟩, ⟨495, "DU/2010/617"⟩, ⟨527, "DU/2018/1668"⟩, ⟨539, "DU/2018/1668"⟩, ⟨541, "DU/2010/618"⟩, ⟨579, "DU/2010/619"⟩, ⟨606, "DU/2018/1668"⟩, ⟨659, "DU/2010/857"⟩, ⟨660, "DU/2010/1228"⟩, ⟨662, "DU/2011/1039"⟩, ⟨664, "DU/2011/13"⟩, ⟨664, "DU/2018/1668"⟩, ⟨665, "DU/2011/408"⟩, ⟨666, "DU/2011/654"⟩, ⟨671, "DU/2011/981"⟩, ⟨677, "DU/2011/1039"⟩, ⟨684, "DU/2018/1668"⟩, ⟨688, "DU/2011/1368"⟩, ⟨690, "DU/2018/1668"⟩, ⟨691, "DU/2011/1385"⟩, ⟨694, "DU/2011/1386"⟩, ⟨695, "DU/2012/1068"⟩, ⟨696, "DU/2013/1304"⟩, ⟨697, "DU/2013/1650"⟩, ⟨710, "DU/2018/1668"⟩, ⟨717, "DU/2014/932"⟩, ⟨720, "DU/2014/1533"⟩, ⟨721, "DU/2018/1668"⟩, ⟨727, "DU/2014/1741"⟩, ⟨727, "DU/2018/1668"⟩, ⟨728, "DU/2014/1863"⟩, ⟨729, "DU/2015/266"⟩, ⟨731, "DU/2018/1668"⟩, ⟨766, "DU/2015/478"⟩, ⟨768, "DU/2018/1668"⟩, ⟨769, "DU/2015/1348"⟩, ⟨770, "DU/2015/1844"⟩, ⟨771, "DU/2015/1994"⟩, ⟨777, "DU/2016/64"⟩, ⟨796, "DU/2016/65"⟩, ⟨806, "DU/2016/177"⟩, ⟨807, "DU/2016/195"⟩, ⟨810, "DU/2018/1668"⟩, ⟨811, "DU/2016/1920"⟩, ⟨812, "DU/2017/59"⟩, ⟨812, "DU/2018/1668"⟩, ⟨813, "DU/2016/2261"⟩, ⟨814, "DU/2016/2259"⟩, ⟨815, "DU/2016/2260"⟩, ⟨816, "DU/2017/599"⟩, ⟨820, "DU/2017/919"⟩, ⟨821, "DU/2017/1089"⟩, ⟨822, "DU/2017/1530"⟩, ⟨863, "DU/2017/1566"⟩, ⟨866, "DU/2018/138"⟩, ⟨870, "DU/2018/729"⟩, ⟨873, "DU/2018/771"⟩, ⟨874, "DU/2018/1000"⟩, ⟨875, "DU/2018/1668"⟩, ⟨910, "DU/1960/168"⟩, ⟨1149, "DU/1989/104"⟩, ⟨1224, "DU/2016/2169"⟩, ⟨1263, "DU/2009/1240"⟩, ⟨1367, "DU/1960/168"⟩, ⟨1460, "DU/2009/1240"⟩, ⟨1463, "DU/1994/591"⟩, ⟨1464, "DU/2018/1668"⟩, ⟨1465, "DU/2016/2259"⟩, ⟨1472, "DU/2015/249"⟩, ⟨1515, "DU/2010/618"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2001/804"⟩, ⟨1, "DU/2001/679"⟩, ⟨1, "DU/2005/491"⟩, ⟨1, "DU/2009/1474"⟩, ⟨18, "DU/1967/220"⟩, ⟨75, "DU/2005/1365"⟩, ⟨141, "DU/1997/882"⟩, ⟨202, "DU/2001/473"⟩, ⟨208, "DU/2001/804"⟩, ⟨298, "DU/2004/177"⟩, ⟨303, "DU/2004/1001"⟩, ⟨332, "DU/2005/491"⟩, ⟨416, "DU/2009/1474"⟩, ⟨768, "DU/2005/1365"⟩, ⟨810, "DU/2016/352"⟩, ⟨878, "DU/1998/685"⟩, ⟨879, "DU/2003/595"⟩, ⟨880, "DU/2005/1365"⟩, ⟨881, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1669

import PlLaw.Ext

/-! DU/2018/1669: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1669
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1980/18" => .obowiazujacy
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
  | "DU/2001/1083" => .uchylony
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
  | "DU/2006/1225" => .obowiazujacy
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
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1533" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/932" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/2018/1668"⟩, ⟨13, "DU/1959/62"⟩, ⟨19, "DU/1980/18"⟩, ⟨20, "DU/1982/124"⟩, ⟨21, "DU/1982/145"⟩, ⟨22, "DU/1982/230"⟩, ⟨23, "DU/1984/268"⟩, ⟨24, "DU/1985/60"⟩, ⟨27, "DU/1989/154"⟩, ⟨28, "DU/1989/163"⟩, ⟨33, "DU/1990/179"⟩, ⟨36, "DU/1991/27"⟩, ⟨40, "DU/1991/31"⟩, ⟨41, "DU/1991/91"⟩, ⟨42, "DU/1991/179"⟩, ⟨50, "DU/1991/266"⟩, ⟨51, "DU/1991/350"⟩, ⟨66, "DU/1991/351"⟩, ⟨69, "DU/1991/400"⟩, ⟨80, "DU/1991/425"⟩, ⟨84, "DU/1991/444"⟩, ⟨87, "DU/1992/86"⟩, ⟨95, "DU/1993/200"⟩, ⟨96, "DU/1994/83"⟩, ⟨100, "DU/1994/163"⟩, ⟨101, "DU/1994/414"⟩, ⟨105, "DU/1994/600"⟩, ⟨106, "DU/1995/439"⟩, ⟨107, "DU/1996/475"⟩, ⟨112, "DU/1996/492"⟩, ⟨113, "DU/1997/24"⟩, ⟨114, "DU/1997/152"⟩, ⟨126, "DU/1997/602"⟩, ⟨129, "DU/1997/539"⟩, ⟨132, "DU/1997/593"⟩, ⟨137, "DU/1997/741"⟩, ⟨138, "DU/1997/740"⟩, ⟨142, "DU/1997/943"⟩, ⟨148, "DU/1998/887"⟩, ⟨162, "DU/1999/636"⟩, ⟨163, "DU/1999/762"⟩, ⟨164, "DU/1999/884"⟩, ⟨165, "DU/1999/999"⟩, ⟨185, "DU/2000/440"⟩, ⟨186, "DU/2000/1118"⟩, ⟨187, "DU/2000/1158"⟩, ⟨192, "DU/2001/18"⟩, ⟨197, "DU/2001/42"⟩, ⟨201, "DU/2001/509"⟩, ⟨202, "DU/2001/636"⟩, ⟨205, "DU/2001/677"⟩, ⟨207, "DU/2001/760"⟩, ⟨208, "DU/2001/761"⟩, ⟨209, "DU/2001/785"⟩, ⟨210, "DU/2001/763"⟩, ⟨212, "DU/2001/811"⟩, ⟨224, "DU/2001/1088"⟩, ⟨225, "DU/2001/1070"⟩, ⟨242, "DU/2001/1198"⟩, ⟨243, "DU/2001/1381"⟩, ⟨258, "DU/2001/1451"⟩, ⟨261, "DU/2002/676"⟩, ⟨266, "DU/2002/1007"⟩, ⟨267, "DU/2002/1673"⟩, ⟨271, "DU/2002/1682"⟩, ⟨272, "DU/2003/533"⟩, ⟨275, "DU/2003/534"⟩, ⟨278, "DU/2003/1176"⟩, ⟨279, "DU/2003/1268"⟩, ⟨280, "DU/2003/1568"⟩, ⟨281, "DU/2003/1612"⟩, ⟨282, "DU/2003/2255"⟩, ⟨290, "DU/2004/95"⟩, ⟨292, "DU/2004/535"⟩, ⟨293, "DU/2004/622"⟩, ⟨300, "DU/2004/1206"⟩, ⟨301, "DU/2004/1962"⟩, ⟨302, "DU/2004/2135"⟩, ⟨317, "DU/2004/2414"⟩, ⟨318, "DU/2004/2702"⟩, ⟨319, "DU/2005/114"⟩, ⟨320, "DU/2005/565"⟩, ⟨326, "DU/2005/755"⟩, ⟨327, "DU/2005/1411"⟩, ⟨330, "DU/2005/1485"⟩, ⟨331, "DU/2005/1538"⟩, ⟨332, "DU/2006/708"⟩, ⟨338, "DU/2006/709"⟩, ⟨339, "DU/2006/710"⟩, ⟨342, "DU/2006/1200"⟩, ⟨343, "DU/2006/1225"⟩, ⟨349, "DU/2006/1410"⟩, ⟨354, "DU/2006/1354"⟩, ⟨355, "DU/2006/1592"⟩, ⟨362, "DU/2006/1635"⟩, ⟨365, "DU/2006/1658"⟩, ⟨366, "DU/2007/331"⟩, ⟨369, "DU/2007/1280"⟩, ⟨370, "DU/2007/1378"⟩, ⟨376, "DU/2008/634"⟩, ⟨379, "DU/2008/730"⟩, ⟨383, "DU/2008/1110"⟩, ⟨384, "DU/2008/1227"⟩, ⟨387, "DU/2009/419"⟩, ⟨388, "DU/2008/1458"⟩, ⟨389, "DU/2011/168"⟩, ⟨392, "DU/2008/1570"⟩, ⟨393, "DU/2009/157"⟩, ⟨401, "DU/2009/1070"⟩, ⟨404, "DU/2009/1240"⟩, ⟨410, "DU/2009/1708"⟩, ⟨415, "DU/2010/523"⟩, ⟨434, "DU/2010/616"⟩, ⟨481, "DU/2010/617"⟩, ⟨523, "DU/2010/618"⟩, ⟨561, "DU/2010/619"⟩, ⟨638, "DU/2010/857"⟩, ⟨639, "DU/2010/1228"⟩, ⟨643, "DU/2011/13"⟩, ⟨644, "DU/2011/408"⟩, ⟨645, "DU/2011/654"⟩, ⟨650, "DU/2011/981"⟩, ⟨656, "DU/2011/1039"⟩, ⟨667, "DU/2011/1368"⟩, ⟨670, "DU/2011/1385"⟩, ⟨673, "DU/2011/1386"⟩, ⟨674, "DU/2012/1068"⟩, ⟨675, "DU/2013/1304"⟩, ⟨676, "DU/2013/1650"⟩, ⟨696, "DU/2014/932"⟩, ⟨699, "DU/2014/1533"⟩, ⟨706, "DU/2014/1741"⟩, ⟨707, "DU/2014/1863"⟩, ⟨708, "DU/2015/266"⟩, ⟨745, "DU/2015/478"⟩, ⟨748, "DU/2015/1348"⟩, ⟨749, "DU/2015/1844"⟩, ⟨750, "DU/2015/1994"⟩, ⟨756, "DU/2016/64"⟩, ⟨775, "DU/2016/65"⟩, ⟨785, "DU/2016/177"⟩, ⟨786, "DU/2016/195"⟩, ⟨790, "DU/2016/1920"⟩, ⟨791, "DU/2017/59"⟩, ⟨792, "DU/2016/2261"⟩, ⟨793, "DU/2016/2259"⟩, ⟨794, "DU/2016/2260"⟩, ⟨795, "DU/2017/599"⟩, ⟨799, "DU/2017/919"⟩, ⟨800, "DU/2017/1089"⟩, ⟨801, "DU/2017/1530"⟩, ⟨840, "DU/2017/1566"⟩, ⟨843, "DU/2018/138"⟩, ⟨847, "DU/2018/729"⟩, ⟨850, "DU/2018/771"⟩, ⟨851, "DU/2018/1000"⟩, ⟨887, "DU/1960/168"⟩, ⟨1124, "DU/1989/104"⟩, ⟨1199, "DU/2016/2169"⟩, ⟨1239, "DU/2009/1240"⟩, ⟨1351, "DU/1960/168"⟩, ⟨1446, "DU/2009/1240"⟩, ⟨1449, "DU/1994/591"⟩, ⟨1450, "DU/2018/1668"⟩, ⟨1451, "DU/2016/2259"⟩, ⟨1458, "DU/2015/249"⟩, ⟨1503, "DU/2010/618"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/1967/220"⟩, ⟨75, "DU/2005/1365"⟩, ⟨141, "DU/1997/882"⟩, ⟨200, "DU/2001/473"⟩, ⟨206, "DU/2001/804"⟩, ⟨211, "DU/2001/679"⟩, ⟨228, "DU/2001/1083"⟩, ⟨291, "DU/2004/177"⟩, ⟨296, "DU/2004/1001"⟩, ⟨325, "DU/2005/491"⟩, ⟨409, "DU/2009/1474"⟩, ⟨789, "DU/2016/352"⟩, ⟨855, "DU/1998/685"⟩, ⟨856, "DU/2003/595"⟩, ⟨857, "DU/2005/1365"⟩, ⟨858, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1669

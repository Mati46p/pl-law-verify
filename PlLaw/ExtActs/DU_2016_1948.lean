import PlLaw.Ext

/-! DU/2016/1948: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1948
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/812" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1590" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/684" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2006/1381" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/556" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2009/649" => .uchylony
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/278" => .uchylony
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/168" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/362" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2014/1215" => .uchylony
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2015/1130" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1269" => .uchylony
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/1649" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2016/1454" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/669" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1947"⟩, ⟨4, "DU/1964/296"⟩, ⟨14, "DU/1966/151"⟩, ⟨44, "DU/1980/18"⟩, ⟨45, "DU/1981/122"⟩, ⟨46, "DU/1982/147"⟩, ⟨49, "DU/1983/173"⟩, ⟨59, "DU/1983/207"⟩, ⟨62, "DU/1985/60"⟩, ⟨65, "DU/1989/10"⟩, ⟨66, "DU/1989/154"⟩, ⟨67, "DU/1989/163"⟩, ⟨68, "DU/1990/95"⟩, ⟨73, "DU/1990/179"⟩, ⟨77, "DU/1990/462"⟩, ⟨87, "DU/1991/91"⟩, ⟨88, "DU/1991/236"⟩, ⟨89, "DU/1991/350"⟩, ⟨93, "DU/2016/1947"⟩, ⟨105, "DU/1991/444"⟩, ⟨109, "DU/1992/86"⟩, ⟨115, "DU/1992/254"⟩, ⟨116, "DU/1992/450"⟩, ⟨117, "DU/1994/627"⟩, ⟨122, "DU/1995/433"⟩, ⟨123, "DU/1995/702"⟩, ⟨124, "DU/1997/926"⟩, ⟨129, "DU/2005/565"⟩, ⟨140, "DU/1996/475"⟩, ⟨149, "DU/1997/348"⟩, ⟨177, "DU/1997/555"⟩, ⟨182, "DU/1997/557"⟩, ⟨185, "DU/1997/602"⟩, ⟨222, "DU/1997/604"⟩, ⟨223, "DU/1997/724"⟩, ⟨224, "DU/1997/679"⟩, ⟨227, "DU/1997/776"⟩, ⟨228, "DU/1997/934"⟩, ⟨229, "DU/1997/926"⟩, ⟨239, "DU/1997/939"⟩, ⟨242, "DU/2016/1947"⟩, ⟨251, "DU/1997/943"⟩, ⟨254, "DU/1997/1080"⟩, ⟨255, "DU/1998/576"⟩, ⟨260, "DU/1998/578"⟩, ⟨265, "DU/1998/887"⟩, ⟨281, "DU/1998/1118"⟩, ⟨284, "DU/1999/548"⟩, ⟨287, "DU/1999/549"⟩, ⟨291, "DU/1999/930"⟩, ⟨294, "DU/2016/1947"⟩, ⟨317, "DU/1999/1255"⟩, ⟨320, "DU/2000/580"⟩, ⟨323, "DU/2000/959"⟩, ⟨326, "DU/2000/1099"⟩, ⟨353, "DU/2016/1947"⟩, ⟨363, "DU/2001/18"⟩, ⟨368, "DU/2000/1250"⟩, ⟨375, "DU/2001/44"⟩, ⟨379, "DU/2001/636"⟩, ⟨387, "DU/2001/812"⟩, ⟨393, "DU/2001/1189"⟩, ⟨397, "DU/2001/1070"⟩, ⟨398, "DU/2001/1148"⟩, ⟨399, "DU/2001/1353"⟩, ⟨402, "DU/2001/1371"⟩, ⟨413, "DU/2001/1381"⟩, ⟨414, "DU/2002/676"⟩, ⟨418, "DU/2002/1007"⟩, ⟨420, "DU/2016/1947"⟩, ⟨421, "DU/2002/1112"⟩, ⟨428, "DU/2002/1178"⟩, ⟨431, "DU/2002/1270"⟩, ⟨434, "DU/2002/1800"⟩, ⟨435, "DU/2002/1673"⟩, ⟨439, "DU/2003/535"⟩, ⟨442, "DU/2003/789"⟩, ⟨445, "DU/2003/873"⟩, ⟨446, "DU/2003/1568"⟩, ⟨450, "DU/2003/1152"⟩, ⟨460, "DU/2004/287"⟩, ⟨461, "DU/2004/386"⟩, ⟨462, "DU/2004/535"⟩, ⟨483, "DU/2009/11"⟩, ⟨499, "DU/2004/622"⟩, ⟨531, "DU/2004/1206"⟩, ⟨535, "DU/2004/1291"⟩, ⟨536, "DU/2004/1546"⟩, ⟨553, "DU/2004/2135"⟩, ⟨554, "DU/2005/202"⟩, ⟨555, "DU/2005/684"⟩, ⟨556, "DU/2005/1485"⟩, ⟨563, "DU/2005/1538"⟩, ⟨568, "DU/2006/708"⟩, ⟨569, "DU/2006/1119"⟩, ⟨570, "DU/2006/1353"⟩, ⟨571, "DU/2006/1225"⟩, ⟨571, "DU/2016/1947"⟩, ⟨572, "DU/2006/1199"⟩, ⟨575, "DU/2006/1200"⟩, ⟨576, "DU/2006/1381"⟩, ⟨577, "DU/2006/1592"⟩, ⟨580, "DU/2006/1658"⟩, ⟨581, "DU/2007/343"⟩, ⟨585, "DU/2007/556"⟩, ⟨586, "DU/2007/589"⟩, ⟨591, "DU/2007/859"⟩, ⟨597, "DU/2007/1170"⟩, ⟨613, "DU/2008/1055"⟩, ⟨622, "DU/2008/1505"⟩, ⟨629, "DU/2011/168"⟩, ⟨630, "DU/2009/11"⟩, ⟨769, "DU/2016/1947"⟩, ⟨910, "DU/2009/206"⟩, ⟨913, "DU/2009/619"⟩, ⟨917, "DU/2009/1240"⟩, ⟨925, "DU/2016/1947"⟩, ⟨931, "DU/2012/855"⟩, ⟨933, "DU/2013/1289"⟩, ⟨936, "DU/2009/1540"⟩, ⟨951, "DU/2010/530"⟩, ⟨957, "DU/2010/1228"⟩, ⟨960, "DU/2010/1131"⟩, ⟨968, "DU/2010/1427"⟩, ⟨971, "DU/2011/151"⟩, ⟨972, "DU/2011/654"⟩, ⟨973, "DU/2011/1368"⟩, ⟨974, "DU/2011/1367"⟩, ⟨979, "DU/2011/1371"⟩, ⟨984, "DU/2012/362"⟩, ⟨989, "DU/2012/1529"⟩, ⟨990, "DU/2013/628"⟩, ⟨995, "DU/2013/888"⟩, ⟨996, "DU/2013/1289"⟩, ⟨997, "DU/2013/1650"⟩, ⟨1009, "DU/2014/1146"⟩, ⟨1011, "DU/2014/1200"⟩, ⟨1012, "DU/2014/1822"⟩, ⟨1033, "DU/2015/222"⟩, ⟨1036, "DU/2015/881"⟩, ⟨1039, "DU/2015/978"⟩, ⟨1040, "DU/2015/1130"⟩, ⟨1040, "DU/2016/1947"⟩, ⟨1041, "DU/2015/1223"⟩, ⟨1047, "DU/2015/1358"⟩, ⟨1048, "DU/2015/1273"⟩, ⟨1051, "DU/2015/1649"⟩, ⟨1057, "DU/2015/1844"⟩, ⟨1060, "DU/2015/1712"⟩, ⟨1077, "DU/2016/669"⟩, ⟨1078, "DU/2016/781"⟩, ⟨1083, "DU/2016/862"⟩, ⟨1084, "DU/2016/904"⟩, ⟨1086, "DU/2002/676"⟩, ⟨1087, "DU/2016/1206"⟩, ⟨1090, "DU/2016/1454"⟩, ⟨1091, "DU/1997/926"⟩, ⟨1091, "DU/2016/1947"⟩, ⟨1163, "DU/1960/168"⟩, ⟨1172, "DU/2008/1505"⟩, ⟨1209, "DU/1994/163"⟩, ⟨1210, "DU/1994/163"⟩, ⟨1213, "DU/2006/1592"⟩, ⟨1229, "DU/2008/1505"⟩, ⟨1289, "DU/1995/702"⟩, ⟨1290, "DU/1997/926"⟩, ⟨1292, "DU/1997/926"⟩, ⟨1293, "DU/2004/535"⟩, ⟨1294, "DU/2009/11"⟩, ⟨1295, "DU/2009/11"⟩, ⟨1296, "DU/2012/362"⟩, ⟨1301, "DU/1999/930"⟩, ⟨1304, "DU/1994/591"⟩, ⟨1324, "DU/1997/926"⟩, ⟨1355, "DU/1997/926"⟩, ⟨1386, "DU/1997/926"⟩, ⟨1392, "DU/2009/11"⟩, ⟨1393, "DU/2009/11"⟩, ⟨1394, "DU/2009/1540"⟩, ⟨1420, "DU/1994/627"⟩, ⟨1421, "DU/1994/627"⟩, ⟨1422, "DU/1994/627"⟩, ⟨1423, "DU/2007/343"⟩, ⟨1424, "DU/2007/343"⟩, ⟨1435, "DU/2004/622"⟩, ⟨1444, "DU/2001/1371"⟩, ⟨1471, "DU/1960/168"⟩, ⟨1486, "DU/2008/1505"⟩, ⟨1499, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨93, "DU/2009/1323"⟩, ⟨329, "DU/2000/1216"⟩, ⟨380, "DU/2001/679"⟩, ⟨396, "DU/2001/1229"⟩, ⟨451, "DU/2003/1590"⟩, ⟨454, "DU/2004/94"⟩, ⟨530, "DU/2004/1001"⟩, ⟨541, "DU/2004/1807"⟩, ⟨546, "DU/2004/94"⟩, ⟨547, "DU/2004/1800"⟩, ⟨914, "DU/2009/649"⟩, ⟨928, "DU/2009/1323"⟩, ⟨950, "DU/2010/278"⟩, ⟨956, "DU/2010/679"⟩, ⟨1010, "DU/2014/1215"⟩, ⟨1042, "DU/2015/1269"⟩, ⟨1050, "DU/1991/442"⟩, ⟨1094, "DU/1991/442"⟩, ⟨1096, "DU/2009/1323"⟩, ⟨1097, "DU/2015/1269"⟩, ⟨1389, "DU/1997/117"⟩, ⟨1473, "DU/2016/352"⟩, ⟨1474, "DU/2016/352"⟩, ⟨1475, "DU/2016/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1948

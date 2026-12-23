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
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/2016/1947"⟩, ⟨5, "DU/1964/296"⟩, ⟨15, "DU/1966/151"⟩, ⟨44, "DU/1980/18"⟩, ⟨45, "DU/1981/122"⟩, ⟨46, "DU/1982/147"⟩, ⟨49, "DU/1983/173"⟩, ⟨58, "DU/1983/207"⟩, ⟨61, "DU/1985/60"⟩, ⟨64, "DU/1989/10"⟩, ⟨65, "DU/1989/154"⟩, ⟨66, "DU/1989/163"⟩, ⟨67, "DU/1990/95"⟩, ⟨72, "DU/1990/179"⟩, ⟨76, "DU/1990/462"⟩, ⟨85, "DU/1991/91"⟩, ⟨86, "DU/1991/236"⟩, ⟨87, "DU/1991/350"⟩, ⟨91, "DU/2016/1947"⟩, ⟨103, "DU/1991/444"⟩, ⟨107, "DU/1992/86"⟩, ⟨113, "DU/1992/254"⟩, ⟨114, "DU/1992/450"⟩, ⟨115, "DU/1994/627"⟩, ⟨120, "DU/1995/433"⟩, ⟨121, "DU/1995/702"⟩, ⟨138, "DU/1996/475"⟩, ⟨147, "DU/1997/348"⟩, ⟨175, "DU/1997/555"⟩, ⟨180, "DU/1997/557"⟩, ⟨183, "DU/1997/602"⟩, ⟨220, "DU/1997/604"⟩, ⟨221, "DU/1997/724"⟩, ⟨222, "DU/1997/679"⟩, ⟨225, "DU/1997/776"⟩, ⟨226, "DU/1997/934"⟩, ⟨227, "DU/1997/926"⟩, ⟨235, "DU/1997/939"⟩, ⟨247, "DU/1997/943"⟩, ⟨250, "DU/1997/1080"⟩, ⟨251, "DU/1998/576"⟩, ⟨256, "DU/1998/578"⟩, ⟨261, "DU/1998/887"⟩, ⟨275, "DU/1998/1118"⟩, ⟨278, "DU/1999/548"⟩, ⟨281, "DU/1999/549"⟩, ⟨285, "DU/1999/930"⟩, ⟨307, "DU/1999/1255"⟩, ⟨310, "DU/2000/580"⟩, ⟨313, "DU/2000/959"⟩, ⟨316, "DU/2000/1099"⟩, ⟨352, "DU/2001/18"⟩, ⟨357, "DU/2000/1250"⟩, ⟨364, "DU/2001/44"⟩, ⟨368, "DU/2001/636"⟩, ⟨376, "DU/2001/812"⟩, ⟨382, "DU/2001/1189"⟩, ⟨386, "DU/2001/1070"⟩, ⟨387, "DU/2001/1148"⟩, ⟨388, "DU/2001/1353"⟩, ⟨391, "DU/2001/1371"⟩, ⟨402, "DU/2001/1381"⟩, ⟨403, "DU/2002/676"⟩, ⟨407, "DU/2002/1007"⟩, ⟨410, "DU/2002/1112"⟩, ⟨416, "DU/2002/1178"⟩, ⟨419, "DU/2002/1270"⟩, ⟨422, "DU/2002/1800"⟩, ⟨423, "DU/2002/1673"⟩, ⟨427, "DU/2003/535"⟩, ⟨430, "DU/2003/789"⟩, ⟨433, "DU/2003/873"⟩, ⟨434, "DU/2003/1568"⟩, ⟨438, "DU/2003/1152"⟩, ⟨448, "DU/2004/287"⟩, ⟨449, "DU/2004/386"⟩, ⟨450, "DU/2004/535"⟩, ⟨486, "DU/2004/593"⟩, ⟨487, "DU/2004/622"⟩, ⟨519, "DU/2004/1206"⟩, ⟨521, "DU/2004/1291"⟩, ⟨522, "DU/2004/1546"⟩, ⟨539, "DU/2004/2135"⟩, ⟨540, "DU/2005/202"⟩, ⟨541, "DU/2005/684"⟩, ⟨542, "DU/2005/1485"⟩, ⟨549, "DU/2005/1538"⟩, ⟨554, "DU/2006/708"⟩, ⟨555, "DU/2006/1119"⟩, ⟨556, "DU/2006/1353"⟩, ⟨557, "DU/2006/1225"⟩, ⟨558, "DU/2006/1199"⟩, ⟨561, "DU/2006/1200"⟩, ⟨562, "DU/2006/1381"⟩, ⟨563, "DU/2006/1592"⟩, ⟨565, "DU/2006/1658"⟩, ⟨566, "DU/2007/343"⟩, ⟨570, "DU/2007/556"⟩, ⟨571, "DU/2007/589"⟩, ⟨576, "DU/2007/859"⟩, ⟨582, "DU/2007/1170"⟩, ⟨596, "DU/2008/1055"⟩, ⟨605, "DU/2008/1505"⟩, ⟨612, "DU/2011/168"⟩, ⟨613, "DU/2009/11"⟩, ⟨761, "DU/2009/206"⟩, ⟨764, "DU/2009/619"⟩, ⟨768, "DU/2009/1240"⟩, ⟨782, "DU/2012/855"⟩, ⟨786, "DU/2009/1540"⟩, ⟨801, "DU/2010/530"⟩, ⟨807, "DU/2010/1228"⟩, ⟨810, "DU/2010/1131"⟩, ⟨818, "DU/2010/1427"⟩, ⟨821, "DU/2011/151"⟩, ⟨822, "DU/2011/654"⟩, ⟨823, "DU/2011/1368"⟩, ⟨824, "DU/2011/1367"⟩, ⟨829, "DU/2011/1371"⟩, ⟨834, "DU/2012/362"⟩, ⟨839, "DU/2012/1529"⟩, ⟨840, "DU/2013/628"⟩, ⟨845, "DU/2013/888"⟩, ⟨846, "DU/2013/1289"⟩, ⟨847, "DU/2013/1650"⟩, ⟨859, "DU/2014/1146"⟩, ⟨861, "DU/2014/1200"⟩, ⟨862, "DU/2014/1822"⟩, ⟨883, "DU/2015/222"⟩, ⟨886, "DU/2015/881"⟩, ⟨889, "DU/2015/978"⟩, ⟨890, "DU/2015/1130"⟩, ⟨891, "DU/2015/1223"⟩, ⟨897, "DU/2015/1358"⟩, ⟨898, "DU/2015/1273"⟩, ⟨901, "DU/2015/1649"⟩, ⟨906, "DU/2015/1844"⟩, ⟨909, "DU/2015/1712"⟩, ⟨926, "DU/2016/669"⟩, ⟨927, "DU/2016/781"⟩, ⟨932, "DU/2016/862"⟩, ⟨933, "DU/2016/904"⟩, ⟨936, "DU/2016/1206"⟩, ⟨939, "DU/2016/1454"⟩, ⟨1012, "DU/1960/168"⟩, ⟨1022, "DU/2008/1505"⟩, ⟨1057, "DU/1994/163"⟩, ⟨1058, "DU/1994/163"⟩, ⟨1062, "DU/2006/1592"⟩, ⟨1077, "DU/2008/1505"⟩, ⟨1135, "DU/1995/702"⟩, ⟨1136, "DU/1997/926"⟩, ⟨1138, "DU/1997/926"⟩, ⟨1139, "DU/2004/535"⟩, ⟨1140, "DU/2009/11"⟩, ⟨1141, "DU/2009/11"⟩, ⟨1142, "DU/2012/362"⟩, ⟨1147, "DU/1999/930"⟩, ⟨1150, "DU/1994/591"⟩, ⟨1171, "DU/1997/926"⟩, ⟨1200, "DU/1997/926"⟩, ⟨1229, "DU/1997/926"⟩, ⟨1235, "DU/2009/11"⟩, ⟨1236, "DU/2009/11"⟩, ⟨1237, "DU/2009/1540"⟩, ⟨1262, "DU/1994/627"⟩, ⟨1263, "DU/1994/627"⟩, ⟨1264, "DU/1994/627"⟩, ⟨1265, "DU/2007/343"⟩, ⟨1266, "DU/2007/343"⟩, ⟨1277, "DU/2004/622"⟩, ⟨1285, "DU/2001/1371"⟩, ⟨1313, "DU/1960/168"⟩, ⟨1329, "DU/2008/1505"⟩, ⟨1342, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨91, "DU/2009/1323"⟩, ⟨319, "DU/2000/1216"⟩, ⟨369, "DU/2001/679"⟩, ⟨385, "DU/2001/1229"⟩, ⟨439, "DU/2003/1590"⟩, ⟨442, "DU/2004/94"⟩, ⟨518, "DU/2004/1001"⟩, ⟨527, "DU/2004/1807"⟩, ⟨533, "DU/2004/1800"⟩, ⟨765, "DU/2009/649"⟩, ⟨779, "DU/2009/1323"⟩, ⟨800, "DU/2010/278"⟩, ⟨806, "DU/2010/679"⟩, ⟨860, "DU/2014/1215"⟩, ⟨892, "DU/2015/1269"⟩, ⟨900, "DU/1991/442"⟩, ⟨943, "DU/1991/442"⟩, ⟨945, "DU/2009/1323"⟩, ⟨946, "DU/2015/1269"⟩, ⟨1232, "DU/1997/117"⟩, ⟨1315, "DU/2016/352"⟩, ⟨1316, "DU/2016/352"⟩, ⟨1317, "DU/2016/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1948

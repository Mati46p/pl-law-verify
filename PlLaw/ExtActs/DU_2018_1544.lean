import PlLaw.Ext

/-! DU/2018/1544: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1544
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/183" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2245" => .uchylony
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1073" => .uchylony
  | "DU/2017/1223" => .uchylony
  | "DU/2017/1257" => .uchylony
  | "DU/2017/1260" => .uchylony
  | "DU/2017/1368" => .uchylony
  | "DU/2017/1464" => .uchylony
  | "DU/2017/1508" => .uchylony
  | "DU/2017/1524" => .obowiazujacy
  | "DU/2017/1545" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1577" => .uchylony
  | "DU/2017/1778" => .uchylony
  | "DU/2017/1832" => .uchylony
  | "DU/2017/1844" => .uchylony
  | "DU/2017/1845" => .uchylony
  | "DU/2017/1851" => .uchylony
  | "DU/2017/1920" => .uchylony
  | "DU/2017/1951" => .uchylony
  | "DU/2017/1952" => .uchylony
  | "DU/2017/1978" => .uchylony
  | "DU/2017/1993" => .uchylony
  | "DU/2017/2065" => .uchylony
  | "DU/2017/2067" => .uchylony
  | "DU/2017/2159" => .uchylony
  | "DU/2017/2161" => .obowiazujacy
  | "DU/2017/2195" => .uchylony
  | "DU/2017/2200" => .uchylony
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2211" => .uchylony
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/2344" => .uchylony
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/2365" => .uchylony
  | "DU/2017/2405" => .obowiazujacy
  | "DU/2017/2422" => .obowiazujacy
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2017/283" => .uchylony
  | "DU/2017/570" => .uchylony
  | "DU/2017/599" => .obowiazujacy
  | "DU/2017/978" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/107" => .obowiazujacy
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/1090" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/1149" => .obowiazujacy
  | "DU/2018/1218" => .uchylony
  | "DU/2018/123" => .uchylony
  | "DU/2018/1265" => .uchylony
  | "DU/2018/1269" => .uchylony
  | "DU/2018/1276" => .obowiazujacy
  | "DU/2018/1338" => .obowiazujacy
  | "DU/2018/1360" => .uchylony
  | "DU/2018/1375" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1382" => .uchylony
  | "DU/2018/1431" => .uchylony
  | "DU/2018/1467" => .obowiazujacy
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/149" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1499" => .obowiazujacy
  | "DU/2018/1510" => .uchylony
  | "DU/2018/1515" => .obowiazujacy
  | "DU/2018/1532" => .obowiazujacy
  | "DU/2018/167" => .uchylony
  | "DU/2018/23" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/430" => .uchylony
  | "DU/2018/508" => .uchylony
  | "DU/2018/554" => .uchylony
  | "DU/2018/603" => .uchylony
  | "DU/2018/617" => .uchylony
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/685" => .obowiazujacy
  | "DU/2018/696" => .obowiazujacy
  | "DU/2018/697" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/762" => .uchylony
  | "DU/2018/800" => .uchylony
  | "DU/2018/810" => .obowiazujacy
  | "DU/2018/986" => .uchylony
  | "DU/2018/992" => .uchylony
  | "DU/2018/998" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2018/650"⟩, ⟨22, "DU/2018/149"⟩, ⟨22, "DU/2018/650"⟩, ⟨22, "DU/1960/168"⟩, ⟨23, "DU/2018/1467"⟩, ⟨23, "DU/2018/1499"⟩, ⟨23, "DU/1964/296"⟩, ⟨24, "DU/1990/179"⟩, ⟨30, "DU/1990/462"⟩, ⟨32, "DU/1996/491"⟩, ⟨38, "DU/2018/650"⟩, ⟨38, "DU/2018/697"⟩, ⟨38, "DU/2018/1515"⟩, ⟨38, "DU/2018/1532"⟩, ⟨38, "DU/1997/152"⟩, ⟨39, "DU/1997/602"⟩, ⟨40, "DU/1997/769"⟩, ⟨41, "DU/1997/926"⟩, ⟨44, "DU/2018/810"⟩, ⟨44, "DU/2018/1090"⟩, ⟨44, "DU/2018/1467"⟩, ⟨44, "DU/1997/943"⟩, ⟨45, "DU/1998/887"⟩, ⟨46, "DU/2018/1076"⟩, ⟨46, "DU/1999/636"⟩, ⟨47, "DU/2000/580"⟩, ⟨52, "DU/2018/398"⟩, ⟨52, "DU/2018/650"⟩, ⟨52, "DU/2000/1037"⟩, ⟨55, "DU/2001/1070"⟩, ⟨58, "DU/2017/1524"⟩, ⟨58, "DU/2018/650"⟩, ⟨59, "DU/2018/650"⟩, ⟨59, "DU/2001/1353"⟩, ⟨60, "DU/2001/1371"⟩, ⟨63, "DU/2018/650"⟩, ⟨63, "DU/2018/697"⟩, ⟨63, "DU/2018/1039"⟩, ⟨63, "DU/2018/1375"⟩, ⟨63, "DU/2018/1515"⟩, ⟨63, "DU/2001/1381"⟩, ⟨66, "DU/2017/2405"⟩, ⟨66, "DU/2018/138"⟩, ⟨66, "DU/2018/650"⟩, ⟨66, "DU/2018/723"⟩, ⟨66, "DU/2018/730"⟩, ⟨66, "DU/2002/676"⟩, ⟨73, "DU/2018/138"⟩, ⟨73, "DU/2018/398"⟩, ⟨73, "DU/2018/650"⟩, ⟨73, "DU/2018/1338"⟩, ⟨73, "DU/2002/1007"⟩, ⟨74, "DU/2017/2491"⟩, ⟨74, "DU/2018/398"⟩, ⟨74, "DU/2018/685"⟩, ⟨74, "DU/2003/535"⟩, ⟨75, "DU/2017/1566"⟩, ⟨75, "DU/2003/717"⟩, ⟨76, "DU/2003/2255"⟩, ⟨79, "DU/2004/622"⟩, ⟨80, "DU/2018/1149"⟩, ⟨86, "DU/2018/1515"⟩, ⟨86, "DU/2018/1532"⟩, ⟨86, "DU/2004/2135"⟩, ⟨87, "DU/2018/1000"⟩, ⟨87, "DU/2005/565"⟩, ⟨116, "DU/2017/2405"⟩, ⟨116, "DU/2018/138"⟩, ⟨116, "DU/2018/650"⟩, ⟨116, "DU/2018/730"⟩, ⟨116, "DU/2006/708"⟩, ⟨122, "DU/2017/2405"⟩, ⟨122, "DU/2018/650"⟩, ⟨122, "DU/2006/709"⟩, ⟨129, "DU/2018/650"⟩, ⟨129, "DU/2018/1115"⟩, ⟨129, "DU/2006/1410"⟩, ⟨130, "DU/2018/650"⟩, ⟨130, "DU/2018/1000"⟩, ⟨130, "DU/2007/1378"⟩, ⟨133, "DU/2012/855"⟩, ⟨134, "DU/2010/1427"⟩, ⟨139, "DU/2011/151"⟩, ⟨142, "DU/2018/650"⟩, ⟨142, "DU/2011/235"⟩, ⟨145, "DU/2017/2203"⟩, ⟨145, "DU/2011/814"⟩, ⟨146, "DU/2018/697"⟩, ⟨146, "DU/2018/1515"⟩, ⟨146, "DU/2011/657"⟩, ⟨150, "DU/2018/650"⟩, ⟨150, "DU/2018/697"⟩, ⟨150, "DU/2018/1515"⟩, ⟨150, "DU/2011/696"⟩, ⟨151, "DU/2018/1076"⟩, ⟨151, "DU/2011/887"⟩, ⟨152, "DU/2018/650"⟩, ⟨152, "DU/2018/1000"⟩, ⟨152, "DU/2018/1515"⟩, ⟨152, "DU/2011/1039"⟩, ⟨153, "DU/2018/1000"⟩, ⟨153, "DU/2018/1479"⟩, ⟨153, "DU/2013/21"⟩, ⟨154, "DU/2014/183"⟩, ⟨154, "DU/2015/1311"⟩, ⟨154, "DU/2016/1579"⟩, ⟨154, "DU/2018/696"⟩, ⟨155, "DU/2014/498"⟩, ⟨156, "DU/2014/1146"⟩, ⟨157, "DU/2017/2161"⟩, ⟨157, "DU/2014/1863"⟩, ⟨160, "DU/2018/1276"⟩, ⟨160, "DU/2015/478"⟩, ⟨161, "DU/2018/149"⟩, ⟨161, "DU/2018/398"⟩, ⟨161, "DU/2015/978"⟩, ⟨162, "DU/2018/650"⟩, ⟨162, "DU/2018/1479"⟩, ⟨162, "DU/2015/881"⟩, ⟨163, "DU/2017/2361"⟩, ⟨163, "DU/2018/398"⟩, ⟨163, "DU/2015/1274"⟩, ⟨164, "DU/2018/107"⟩, ⟨164, "DU/2018/138"⟩, ⟨164, "DU/2018/650"⟩, ⟨164, "DU/2018/1000"⟩, ⟨164, "DU/2018/1076"⟩, ⟨164, "DU/2016/195"⟩, ⟨168, "DU/2018/650"⟩, ⟨168, "DU/2018/723"⟩, ⟨168, "DU/2018/1000"⟩, ⟨168, "DU/2018/1039"⟩, ⟨168, "DU/2018/1499"⟩, ⟨168, "DU/2016/1947"⟩, ⟨174, "DU/2016/2261"⟩, ⟨174, "DU/2018/723"⟩, ⟨175, "DU/2017/599"⟩, ⟨176, "DU/2017/2217"⟩, ⟨176, "DU/2018/1000"⟩, ⟨177, "DU/2017/2422"⟩, ⟨178, "DU/2018/138"⟩, ⟨178, "DU/2018/650"⟩, ⟨178, "DU/2018/730"⟩, ⟨184, "DU/2018/647"⟩, ⟨188, "DU/2003/2255"⟩, ⟨190, "DU/2007/1378"⟩, ⟨191, "DU/2011/235"⟩, ⟨192, "DU/2014/1863"⟩, ⟨193, "DU/2016/195"⟩, ⟨194, "DU/2018/647"⟩, ⟨206, "DU/2018/730"⟩, ⟨206, "DU/2010/1131"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨22, "DU/2017/1257"⟩, ⟨23, "DU/2018/1360"⟩, ⟨24, "DU/2017/2067"⟩, ⟨30, "DU/2017/2365"⟩, ⟨38, "DU/2018/617"⟩, ⟨39, "DU/2017/1260"⟩, ⟨40, "DU/2018/986"⟩, ⟨41, "DU/2018/800"⟩, ⟨44, "DU/2018/762"⟩, ⟨45, "DU/2017/1778"⟩, ⟨46, "DU/2017/1368"⟩, ⟨47, "DU/2018/1218"⟩, ⟨52, "DU/2017/1577"⟩, ⟨55, "DU/2018/23"⟩, ⟨58, "DU/2016/2245"⟩, ⟨58, "DU/2001/1083"⟩, ⟨59, "DU/2018/430"⟩, ⟨60, "DU/2017/2200"⟩, ⟨63, "DU/2017/2211"⟩, ⟨66, "DU/2017/1920"⟩, ⟨73, "DU/2017/283"⟩, ⟨74, "DU/2017/2344"⟩, ⟨75, "DU/2017/1073"⟩, ⟨75, "DU/2018/1496"⟩, ⟨76, "DU/2017/1952"⟩, ⟨79, "DU/2018/167"⟩, ⟨80, "DU/2018/1265"⟩, ⟨80, "DU/2004/1001"⟩, ⟨86, "DU/2018/1510"⟩, ⟨87, "DU/2017/570"⟩, ⟨116, "DU/2017/1993"⟩, ⟨122, "DU/2017/1978"⟩, ⟨129, "DU/2017/2195"⟩, ⟨130, "DU/2018/554"⟩, ⟨133, "DU/2017/2065"⟩, ⟨134, "DU/2018/1382"⟩, ⟨139, "DU/2017/978"⟩, ⟨142, "DU/2018/603"⟩, ⟨145, "DU/2017/2159"⟩, ⟨146, "DU/2017/1845"⟩, ⟨150, "DU/2017/1844"⟩, ⟨151, "DU/2018/998"⟩, ⟨152, "DU/2018/123"⟩, ⟨153, "DU/2018/992"⟩, ⟨155, "DU/2017/1223"⟩, ⟨156, "DU/2018/1431"⟩, ⟨157, "DU/2017/1832"⟩, ⟨160, "DU/2018/1269"⟩, ⟨161, "DU/2017/1508"⟩, ⟨162, "DU/2017/1951"⟩, ⟨163, "DU/2017/1545"⟩, ⟨164, "DU/2017/1851"⟩, ⟨168, "DU/2018/508"⟩, ⟨189, "DU/2004/1001"⟩, ⟨206, "DU/2017/1464"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1544

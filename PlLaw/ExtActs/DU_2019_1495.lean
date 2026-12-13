import PlLaw.Ext

/-! DU/2019/1495: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1495
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2008/1569" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/740" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/529" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2016/592" => .uchylony
  | "DU/2016/883" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/194" => .uchylony
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/1183" => .uchylony
  | "DU/2018/1259" => .uchylony
  | "DU/2018/1267" => .uchylony
  | "DU/2018/1311" => .uchylony
  | "DU/2018/1323" => .uchylony
  | "DU/2018/1355" => .uchylony
  | "DU/2018/1530" => .uchylony
  | "DU/2018/1563" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1637" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1906" => .uchylony
  | "DU/2018/2016" => .uchylony
  | "DU/2018/2068" => .uchylony
  | "DU/2018/2142" => .uchylony
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/2174" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2188" => .uchylony
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2214" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2268" => .uchylony
  | "DU/2018/2335" => .uchylony
  | "DU/2018/2386" => .uchylony
  | "DU/2018/2389" => .uchylony
  | "DU/2018/2435" => .uchylony
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/792" => .uchylony
  | "DU/2019/1000" => .uchylony
  | "DU/2019/1018" => .obowiazujacy
  | "DU/2019/1040" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1074" => .obowiazujacy
  | "DU/2019/1079" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1124" => .uchylony
  | "DU/2019/1145" => .uchylony
  | "DU/2019/1172" => .uchylony
  | "DU/2019/1210" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1239" => .uchylony
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1287" => .obowiazujacy
  | "DU/2019/129" => .uchylony
  | "DU/2019/1291" => .uchylony
  | "DU/2019/1292" => .uchylony
  | "DU/2019/134" => .uchylony
  | "DU/2019/1358" => .obowiazujacy
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1394" => .obowiazujacy
  | "DU/2019/1396" => .uchylony
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1435" => .obowiazujacy
  | "DU/2019/1437" => .uchylony
  | "DU/2019/1438" => .uchylony
  | "DU/2019/1440" => .uchylony
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1468" => .uchylony
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1474" => .obowiazujacy
  | "DU/2019/235" => .obowiazujacy
  | "DU/2019/268" => .uchylony
  | "DU/2019/300" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/31" => .uchylony
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2019/361" => .uchylony
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/412" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2019/43" => .uchylony
  | "DU/2019/471" => .uchylony
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/498" => .uchylony
  | "DU/2019/499" => .uchylony
  | "DU/2019/52" => .uchylony
  | "DU/2019/525" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/540" => .uchylony
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/58" => .uchylony
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/622" => .uchylony
  | "DU/2019/63" => .uchylony
  | "DU/2019/643" => .obowiazujacy
  | "DU/2019/659" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/755" => .uchylony
  | "DU/2019/795" => .uchylony
  | "DU/2019/847" => .uchylony
  | "DU/2019/850" => .uchylony
  | "DU/2019/864" => .uchylony
  | "DU/2019/865" => .uchylony
  | "DU/2019/868" => .uchylony
  | "DU/2019/875" => .obowiazujacy
  | "DU/2019/900" => .uchylony
  | "DU/2019/912" => .obowiazujacy
  | "DU/2019/924" => .obowiazujacy
  | "DU/2019/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨5, "DU/2019/1469"⟩, ⟨5, "DU/1964/296"⟩, ⟨27, "DU/1966/151"⟩, ⟨28, "DU/2019/1043"⟩, ⟨28, "DU/1974/141"⟩, ⟨29, "DU/2019/698"⟩, ⟨29, "DU/2019/730"⟩, ⟨29, "DU/1985/60"⟩, ⟨33, "DU/2018/2245"⟩, ⟨33, "DU/1989/92"⟩, ⟨49, "DU/2019/730"⟩, ⟨49, "DU/1991/91"⟩, ⟨60, "DU/2019/125"⟩, ⟨60, "DU/2019/730"⟩, ⟨60, "DU/1991/131"⟩, ⟨61, "DU/2019/1358"⟩, ⟨61, "DU/2019/1394"⟩, ⟨61, "DU/1991/350"⟩, ⟨65, "DU/2019/1018"⟩, ⟨65, "DU/2019/1309"⟩, ⟨65, "DU/2019/1358"⟩, ⟨65, "DU/1992/86"⟩, ⟨66, "DU/2019/643"⟩, ⟨66, "DU/1993/34"⟩, ⟨67, "DU/1994/591"⟩, ⟨73, "DU/2019/730"⟩, ⟨73, "DU/2019/1018"⟩, ⟨73, "DU/1995/702"⟩, ⟨74, "DU/2019/730"⟩, ⟨74, "DU/2019/1435"⟩, ⟨74, "DU/1997/348"⟩, ⟨95, "DU/2018/2245"⟩, ⟨95, "DU/1997/740"⟩, ⟨98, "DU/1997/776"⟩, ⟨99, "DU/2018/2215"⟩, ⟨99, "DU/2019/1074"⟩, ⟨99, "DU/2019/1474"⟩, ⟨99, "DU/1997/934"⟩, ⟨108, "DU/1997/939"⟩, ⟨109, "DU/2019/924"⟩, ⟨109, "DU/2019/1018"⟩, ⟨109, "DU/1997/926"⟩, ⟨113, "DU/2019/303"⟩, ⟨113, "DU/2019/730"⟩, ⟨113, "DU/1998/887"⟩, ⟨114, "DU/1998/930"⟩, ⟨119, "DU/2019/492"⟩, ⟨119, "DU/2000/948"⟩, ⟨122, "DU/2018/1669"⟩, ⟨122, "DU/2018/2227"⟩, ⟨122, "DU/2019/730"⟩, ⟨122, "DU/2001/18"⟩, ⟨125, "DU/2001/86"⟩, ⟨131, "DU/2019/1403"⟩, ⟨131, "DU/2001/627"⟩, ⟨132, "DU/2001/747"⟩, ⟨135, "DU/2019/55"⟩, ⟨135, "DU/2019/60"⟩, ⟨135, "DU/2019/125"⟩, ⟨135, "DU/2019/1469"⟩, ⟨135, "DU/2001/1070"⟩, ⟨136, "DU/2001/1371"⟩, ⟨142, "DU/2019/399"⟩, ⟨142, "DU/2019/959"⟩, ⟨142, "DU/2001/1381"⟩, ⟨147, "DU/2018/1629"⟩, ⟨147, "DU/2018/1637"⟩, ⟨147, "DU/2019/235"⟩, ⟨147, "DU/2019/730"⟩, ⟨147, "DU/2002/1112"⟩, ⟨155, "DU/2019/912"⟩, ⟨155, "DU/2003/535"⟩, ⟨156, "DU/2018/2161"⟩, ⟨156, "DU/2018/2193"⟩, ⟨156, "DU/2018/2245"⟩, ⟨156, "DU/2019/525"⟩, ⟨156, "DU/2019/1287"⟩, ⟨159, "DU/2004/535"⟩, ⟨177, "DU/2019/1474"⟩, ⟨177, "DU/2004/1207"⟩, ⟨178, "DU/2018/2215"⟩, ⟨178, "DU/2018/2243"⟩, ⟨178, "DU/2018/2244"⟩, ⟨178, "DU/2019/730"⟩, ⟨178, "DU/2019/875"⟩, ⟨178, "DU/2004/1546"⟩, ⟨179, "DU/2005/114"⟩, ⟨183, "DU/2006/1353"⟩, ⟨186, "DU/2006/1539"⟩, ⟨187, "DU/2006/1635"⟩, ⟨192, "DU/2007/343"⟩, ⟨193, "DU/2019/55"⟩, ⟨193, "DU/2019/730"⟩, ⟨193, "DU/2019/912"⟩, ⟨193, "DU/2007/850"⟩, ⟨194, "DU/2007/1033"⟩, ⟨197, "DU/2008/1570"⟩, ⟨203, "DU/2019/1123"⟩, ⟨203, "DU/2009/11"⟩, ⟨204, "DU/2008/1569"⟩, ⟨205, "DU/2009/740"⟩, ⟨206, "DU/2018/2243"⟩, ⟨206, "DU/2019/326"⟩, ⟨206, "DU/2019/730"⟩, ⟨206, "DU/2019/875"⟩, ⟨206, "DU/2019/1018"⟩, ⟨206, "DU/2012/855"⟩, ⟨207, "DU/2009/1540"⟩, ⟨210, "DU/2010/857"⟩, ⟨211, "DU/2019/730"⟩, ⟨211, "DU/2011/13"⟩, ⟨216, "DU/2011/529"⟩, ⟨219, "DU/2019/1214"⟩, ⟨219, "DU/2011/981"⟩, ⟨229, "DU/2019/730"⟩, ⟨229, "DU/2011/1175"⟩, ⟨234, "DU/2019/1051"⟩, ⟨234, "DU/2012/1529"⟩, ⟨246, "DU/2019/730"⟩, ⟨246, "DU/2014/827"⟩, ⟨247, "DU/2018/2245"⟩, ⟨247, "DU/2019/42"⟩, ⟨247, "DU/2019/60"⟩, ⟨247, "DU/2019/730"⟩, ⟨247, "DU/2015/478"⟩, ⟨248, "DU/2019/730"⟩, ⟨248, "DU/2016/996"⟩, ⟨253, "DU/2016/1206"⟩, ⟨256, "DU/2019/125"⟩, ⟨256, "DU/2019/534"⟩, ⟨256, "DU/2017/1566"⟩, ⟨257, "DU/2018/317"⟩, ⟨260, "DU/2018/646"⟩, ⟨269, "DU/2018/647"⟩, ⟨289, "DU/2019/1214"⟩, ⟨289, "DU/2018/649"⟩, ⟨294, "DU/2018/1162"⟩, ⟨297, "DU/2018/1563"⟩, ⟨300, "DU/2018/1629"⟩, ⟨311, "DU/2018/2538"⟩, ⟨311, "DU/2019/412"⟩, ⟨311, "DU/2019/1210"⟩, ⟨313, "DU/2019/1214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1145"⟩, ⟨5, "DU/2019/1460"⟩, ⟨27, "DU/2019/1438"⟩, ⟨28, "DU/2019/1040"⟩, ⟨29, "DU/2018/2068"⟩, ⟨33, "DU/2018/1267"⟩, ⟨49, "DU/2019/540"⟩, ⟨60, "DU/2018/2214"⟩, ⟨61, "DU/2019/1387"⟩, ⟨65, "DU/2019/865"⟩, ⟨66, "DU/2019/361"⟩, ⟨67, "DU/2019/351"⟩, ⟨73, "DU/2019/63"⟩, ⟨74, "DU/2019/755"⟩, ⟨95, "DU/2018/2142"⟩, ⟨98, "DU/2019/1172"⟩, ⟨99, "DU/2018/1906"⟩, ⟨108, "DU/2018/2187"⟩, ⟨109, "DU/2019/900"⟩, ⟨113, "DU/2019/300"⟩, ⟨114, "DU/2019/43"⟩, ⟨119, "DU/2018/1311"⟩, ⟨122, "DU/2018/792"⟩, ⟨125, "DU/2017/194"⟩, ⟨131, "DU/2019/1396"⟩, ⟨132, "DU/2019/1437"⟩, ⟨135, "DU/2019/52"⟩, ⟨136, "DU/2019/58"⟩, ⟨142, "DU/2019/499"⟩, ⟨147, "DU/2018/1183"⟩, ⟨155, "DU/2019/498"⟩, ⟨156, "DU/2018/1530"⟩, ⟨156, "DU/2003/1966"⟩, ⟨159, "DU/2018/2174"⟩, ⟨177, "DU/2019/850"⟩, ⟨178, "DU/2018/1355"⟩, ⟨179, "DU/2019/1440"⟩, ⟨183, "DU/2019/31"⟩, ⟨186, "DU/2019/268"⟩, ⟨187, "DU/2019/1000"⟩, ⟨192, "DU/2018/1323"⟩, ⟨193, "DU/2016/883"⟩, ⟨194, "DU/2018/1259"⟩, ⟨197, "DU/2019/1239"⟩, ⟨203, "DU/2019/864"⟩, ⟨204, "DU/2016/592"⟩, ⟨205, "DU/2018/2335"⟩, ⟨206, "DU/2018/2386"⟩, ⟨207, "DU/2019/847"⟩, ⟨210, "DU/2019/1468"⟩, ⟨211, "DU/2018/2016"⟩, ⟨211, "DU/2018/2435"⟩, ⟨216, "DU/2019/129"⟩, ⟨219, "DU/2019/868"⟩, ⟨229, "DU/2019/659"⟩, ⟨234, "DU/2018/2188"⟩, ⟨246, "DU/2019/134"⟩, ⟨247, "DU/2018/2389"⟩, ⟨248, "DU/2019/795"⟩, ⟨253, "DU/2019/471"⟩, ⟨256, "DU/2018/2268"⟩, ⟨257, "DU/2019/1124"⟩, ⟨260, "DU/2019/1292"⟩, ⟨269, "DU/2019/1291"⟩, ⟨289, "DU/2019/1079"⟩, ⟨312, "DU/2019/622"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1495

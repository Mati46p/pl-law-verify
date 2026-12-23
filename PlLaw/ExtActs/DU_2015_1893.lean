import PlLaw.Ext

/-! DU/2015/1893: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1893
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2003/1154" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2004/897" => .obowiazujacy
  | "DU/2004/95" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/1414" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1494" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/278" => .uchylony
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/1454" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/529" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2012/1017" => .uchylony
  | "DU/2012/1059" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2012/124" => .uchylony
  | "DU/2012/1314" => .uchylony
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/591" => .uchylony
  | "DU/2012/633" => .uchylony
  | "DU/2012/826" => .uchylony
  | "DU/2013/1036" => .obowiazujacy
  | "DU/2013/1393" => .uchylony
  | "DU/2013/1414" => .uchylony
  | "DU/2013/144" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/262" => .uchylony
  | "DU/2013/330" => .uchylony
  | "DU/2013/499" => .uchylony
  | "DU/2013/50" => .uchylony
  | "DU/2014/1104" => .uchylony
  | "DU/2014/1384" => .uchylony
  | "DU/2014/1435" => .uchylony
  | "DU/2014/1450" => .uchylony
  | "DU/2014/1491" => .obowiazujacy
  | "DU/2014/1512" => .uchylony
  | "DU/2014/1577" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2014/243" => .uchylony
  | "DU/2014/273" => .uchylony
  | "DU/2014/398" => .uchylony
  | "DU/2014/752" => .uchylony
  | "DU/2014/822" => .obowiazujacy
  | "DU/2014/873" => .uchylony
  | "DU/2015/103" => .uchylony
  | "DU/2015/1047" => .uchylony
  | "DU/2015/1087" => .obowiazujacy
  | "DU/2015/1092" => .uchylony
  | "DU/2015/1100" => .uchylony
  | "DU/2015/1142" => .uchylony
  | "DU/2015/1172" => .uchylony
  | "DU/2015/121" => .uchylony
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/1286" => .uchylony
  | "DU/2015/1297" => .uchylony
  | "DU/2015/139" => .uchylony
  | "DU/2015/1401" => .uchylony
  | "DU/2015/1419" => .obowiazujacy
  | "DU/2015/1440" => .uchylony
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2015/155" => .uchylony
  | "DU/2015/163" => .uchylony
  | "DU/2015/1633" => .obowiazujacy
  | "DU/2015/1649" => .obowiazujacy
  | "DU/2015/1753" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | "DU/2015/28" => .obowiazujacy
  | "DU/2015/464" => .uchylony
  | "DU/2015/581" => .uchylony
  | "DU/2015/584" => .uchylony
  | "DU/2015/594" => .uchylony
  | "DU/2015/625" => .uchylony
  | "DU/2015/642" => .uchylony
  | "DU/2015/678" => .uchylony
  | "DU/2015/783" => .uchylony
  | "DU/2015/793" => .uchylony
  | "DU/2015/855" => .obowiazujacy
  | "DU/2015/858" => .uchylony
  | "DU/2015/875" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨49, "DU/1982/230"⟩, ⟨50, "DU/1991/350"⟩, ⟨61, "DU/1994/591"⟩, ⟨62, "DU/1995/439"⟩, ⟨65, "DU/1995/702"⟩, ⟨66, "DU/2015/1633"⟩, ⟨66, "DU/1997/152"⟩, ⟨67, "DU/1997/348"⟩, ⟨73, "DU/1997/602"⟩, ⟨76, "DU/1997/769"⟩, ⟨77, "DU/1998/887"⟩, ⟨78, "DU/1998/930"⟩, ⟨87, "DU/2015/1505"⟩, ⟨87, "DU/2001/18"⟩, ⟨88, "DU/2015/1505"⟩, ⟨88, "DU/2001/44"⟩, ⟨89, "DU/2001/86"⟩, ⟨92, "DU/2001/353"⟩, ⟨93, "DU/2001/761"⟩, ⟨94, "DU/2001/747"⟩, ⟨95, "DU/2013/1650"⟩, ⟨98, "DU/2014/822"⟩, ⟨98, "DU/2002/110"⟩, ⟨101, "DU/2014/1491"⟩, ⟨101, "DU/2015/1087"⟩, ⟨102, "DU/2001/1371"⟩, ⟨107, "DU/2014/1662"⟩, ⟨110, "DU/2002/1007"⟩, ⟨111, "DU/2002/1112"⟩, ⟨115, "DU/2013/1036"⟩, ⟨115, "DU/2015/855"⟩, ⟨115, "DU/2002/1178"⟩, ⟨117, "DU/2003/789"⟩, ⟨118, "DU/2015/1844"⟩, ⟨119, "DU/2004/95"⟩, ⟨122, "DU/2004/386"⟩, ⟨125, "DU/2004/593"⟩, ⟨128, "DU/2015/1649"⟩, ⟨128, "DU/2015/1844"⟩, ⟨128, "DU/2004/622"⟩, ⟨130, "DU/2004/897"⟩, ⟨134, "DU/2004/2135"⟩, ⟨135, "DU/2005/1411"⟩, ⟨136, "DU/2005/1414"⟩, ⟨140, "DU/2015/28"⟩, ⟨140, "DU/2015/875"⟩, ⟨140, "DU/2005/1485"⟩, ⟨141, "DU/2006/127"⟩, ⟨144, "DU/2006/1045"⟩, ⟨147, "DU/2006/1225"⟩, ⟨150, "DU/2015/978"⟩, ⟨150, "DU/2006/1539"⟩, ⟨151, "DU/2006/1635"⟩, ⟨152, "DU/2007/1033"⟩, ⟨153, "DU/2009/11"⟩, ⟨165, "DU/2015/1753"⟩, ⟨165, "DU/2011/13"⟩, ⟨173, "DU/2011/151"⟩, ⟨177, "DU/2011/529"⟩, ⟨181, "DU/2015/1419"⟩, ⟨182, "DU/2011/789"⟩, ⟨183, "DU/2011/1039"⟩, ⟨184, "DU/2011/1175"⟩, ⟨188, "DU/2011/1367"⟩, ⟨188, "DU/2011/1454"⟩, ⟨188, "DU/2015/1273"⟩, ⟨191, "DU/2015/1830"⟩, ⟨191, "DU/2011/1385"⟩, ⟨194, "DU/2012/1512"⟩, ⟨194, "DU/2013/865"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/584"⟩, ⟨0, "DU/2004/1807"⟩, ⟨49, "DU/2015/1286"⟩, ⟨50, "DU/2012/361"⟩, ⟨61, "DU/2013/330"⟩, ⟨62, "DU/2012/591"⟩, ⟨65, "DU/2012/1314"⟩, ⟨66, "DU/2015/464"⟩, ⟨67, "DU/2012/1059"⟩, ⟨73, "DU/2012/1137"⟩, ⟨76, "DU/2015/1142"⟩, ⟨77, "DU/2015/121"⟩, ⟨87, "DU/2014/1512"⟩, ⟨88, "DU/2015/678"⟩, ⟨89, "DU/2015/642"⟩, ⟨92, "DU/2015/103"⟩, ⟨93, "DU/2015/1092"⟩, ⟨94, "DU/2015/139"⟩, ⟨95, "DU/2012/1017"⟩, ⟨95, "DU/2001/679"⟩, ⟨98, "DU/2014/273"⟩, ⟨101, "DU/2014/1384"⟩, ⟨101, "DU/2001/1083"⟩, ⟨102, "DU/2013/1414"⟩, ⟨107, "DU/2013/262"⟩, ⟨107, "DU/2001/1450"⟩, ⟨110, "DU/2015/1100"⟩, ⟨111, "DU/2013/1393"⟩, ⟨115, "DU/2012/826"⟩, ⟨116, "DU/2013/499"⟩, ⟨116, "DU/2002/2052"⟩, ⟨117, "DU/2015/1297"⟩, ⟨118, "DU/2014/1450"⟩, ⟨118, "DU/2003/1154"⟩, ⟨119, "DU/2015/1047"⟩, ⟨122, "DU/2012/633"⟩, ⟨125, "DU/2015/163"⟩, ⟨128, "DU/2015/858"⟩, ⟨129, "DU/2015/1172"⟩, ⟨129, "DU/2004/872"⟩, ⟨130, "DU/2013/50"⟩, ⟨131, "DU/2014/243"⟩, ⟨131, "DU/2004/1800"⟩, ⟨134, "DU/2015/581"⟩, ⟨135, "DU/2015/793"⟩, ⟨139, "DU/2005/1494"⟩, ⟨140, "DU/2012/124"⟩, ⟨141, "DU/2014/1577"⟩, ⟨144, "DU/2014/398"⟩, ⟨147, "DU/2015/594"⟩, ⟨150, "DU/2013/144"⟩, ⟨151, "DU/2015/783"⟩, ⟨152, "DU/2015/625"⟩, ⟨153, "DU/2014/752"⟩, ⟨162, "DU/2010/278"⟩, ⟨165, "DU/2015/1440"⟩, ⟨165, "DU/2015/1890"⟩, ⟨173, "DU/2015/155"⟩, ⟨181, "DU/2014/1104"⟩, ⟨183, "DU/2014/1435"⟩, ⟨184, "DU/2014/873"⟩, ⟨191, "DU/2015/1401"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1893

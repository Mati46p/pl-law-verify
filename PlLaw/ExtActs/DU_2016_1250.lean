import PlLaw.Ext

/-! DU/2016/1250: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1250
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/133" => .uchylony
  | "DU/2010/1496" => .uchylony
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | "DU/2011/789" => .obowiazujacy
  | "DU/2012/1137" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/441" => .obowiazujacy
  | "DU/2012/90" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | "DU/2013/1166" => .uchylony
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2013/168" => .uchylony
  | "DU/2013/763" => .uchylony
  | "DU/2013/934" => .uchylony
  | "DU/2013/966" => .uchylony
  | "DU/2013/984" => .obowiazujacy
  | "DU/2014/1111" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/1199" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2014/1402" => .uchylony
  | "DU/2014/150" => .uchylony
  | "DU/2014/1501" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/1946" => .uchylony
  | "DU/2014/510" => .uchylony
  | "DU/2014/711" => .uchylony
  | "DU/2014/712" => .uchylony
  | "DU/2014/883" => .uchylony
  | "DU/2014/897" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1100" => .uchylony
  | "DU/2015/1165" => .obowiazujacy
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/1229" => .uchylony
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1269" => .uchylony
  | "DU/2015/1297" => .uchylony
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/139" => .uchylony
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/151" => .obowiazujacy
  | "DU/2015/1582" => .obowiazujacy
  | "DU/2015/1590" => .obowiazujacy
  | "DU/2015/1642" => .obowiazujacy
  | "DU/2015/1645" => .obowiazujacy
  | "DU/2015/1753" => .obowiazujacy
  | "DU/2015/1774" => .uchylony
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1815" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1854" => .obowiazujacy
  | "DU/2015/1865" => .uchylony
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2015/1960" => .obowiazujacy
  | "DU/2015/2031" => .uchylony
  | "DU/2015/2071" => .uchylony
  | "DU/2015/211" => .obowiazujacy
  | "DU/2015/2126" => .uchylony
  | "DU/2015/2139" => .uchylony
  | "DU/2015/2143" => .uchylony
  | "DU/2015/2164" => .uchylony
  | "DU/2015/2167" => .uchylony
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2015/2295" => .obowiazujacy
  | "DU/2015/2359" => .uchylony
  | "DU/2015/355" => .uchylony
  | "DU/2015/469" => .uchylony
  | "DU/2015/520" => .uchylony
  | "DU/2015/641" => .uchylony
  | "DU/2015/693" => .obowiazujacy
  | "DU/2015/833" => .uchylony
  | "DU/2015/880" => .uchylony
  | "DU/2015/966" => .uchylony
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1113" => .uchylony
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/21" => .uchylony
  | "DU/2016/250" => .uchylony
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/290" => .uchylony
  | "DU/2016/34" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/353" => .uchylony
  | "DU/2016/383" => .uchylony
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/543" => .uchylony
  | "DU/2016/544" => .obowiazujacy
  | "DU/2016/552" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2016/672" => .uchylony
  | "DU/2016/713" => .uchylony
  | "DU/2016/749" => .obowiazujacy
  | "DU/2016/770" => .obowiazujacy
  | "DU/2016/778" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/900" => .uchylony
  | "DU/2016/903" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/749"⟩, ⟨0, "DU/2016/1020"⟩, ⟨0, "DU/1997/943"⟩, ⟨5, "DU/2015/2281"⟩, ⟨5, "DU/2016/749"⟩, ⟨5, "DU/1959/62"⟩, ⟨9, "DU/2016/996"⟩, ⟨9, "DU/1982/210"⟩, ⟨10, "DU/1989/163"⟩, ⟨13, "DU/1990/179"⟩, ⟨16, "DU/1990/462"⟩, ⟨17, "DU/2013/1044"⟩, ⟨17, "DU/2015/1642"⟩, ⟨17, "DU/2016/266"⟩, ⟨17, "DU/2016/542"⟩, ⟨17, "DU/1991/131"⟩, ⟨24, "DU/2016/961"⟩, ⟨24, "DU/2016/1165"⟩, ⟨24, "DU/1994/414"⟩, ⟨25, "DU/2015/901"⟩, ⟨25, "DU/2016/615"⟩, ⟨25, "DU/2016/770"⟩, ⟨25, "DU/2016/1020"⟩, ⟨25, "DU/1994/627"⟩, ⟨26, "DU/2016/195"⟩, ⟨26, "DU/2016/615"⟩, ⟨26, "DU/1995/654"⟩, ⟨27, "DU/2015/1582"⟩, ⟨27, "DU/2015/1830"⟩, ⟨27, "DU/2015/1854"⟩, ⟨27, "DU/2016/195"⟩, ⟨27, "DU/1996/32"⟩, ⟨28, "DU/2016/1020"⟩, ⟨28, "DU/1996/622"⟩, ⟨29, "DU/1997/602"⟩, ⟨30, "DU/2015/1777"⟩, ⟨30, "DU/2016/65"⟩, ⟨30, "DU/1997/741"⟩, ⟨31, "DU/2016/65"⟩, ⟨31, "DU/2001/42"⟩, ⟨32, "DU/2016/904"⟩, ⟨32, "DU/2016/960"⟩, ⟨33, "DU/2016/831"⟩, ⟨33, "DU/2016/903"⟩, ⟨33, "DU/2001/627"⟩, ⟨34, "DU/2015/1893"⟩, ⟨34, "DU/2001/747"⟩, ⟨35, "DU/2013/984"⟩, ⟨35, "DU/2015/693"⟩, ⟨35, "DU/2015/1220"⟩, ⟨35, "DU/2016/195"⟩, ⟨35, "DU/2001/734"⟩, ⟨36, "DU/2015/1322"⟩, ⟨36, "DU/2015/1777"⟩, ⟨36, "DU/2016/8"⟩, ⟨36, "DU/2001/733"⟩, ⟨37, "DU/2015/1590"⟩, ⟨37, "DU/2015/1645"⟩, ⟨37, "DU/2015/2295"⟩, ⟨38, "DU/2002/253"⟩, ⟨39, "DU/2015/1893"⟩, ⟨39, "DU/2016/544"⟩, ⟨39, "DU/2002/1007"⟩, ⟨40, "DU/2015/1582"⟩, ⟨40, "DU/2016/615"⟩, ⟨40, "DU/2002/1922"⟩, ⟨41, "DU/2003/594"⟩, ⟨42, "DU/2016/904"⟩, ⟨42, "DU/2016/961"⟩, ⟨42, "DU/2003/717"⟩, ⟨54, "DU/2015/1741"⟩, ⟨54, "DU/2015/1753"⟩, ⟨54, "DU/2015/1777"⟩, ⟨54, "DU/2015/1893"⟩, ⟨54, "DU/2016/542"⟩, ⟨54, "DU/2003/789"⟩, ⟨55, "DU/2003/721"⟩, ⟨56, "DU/2016/831"⟩, ⟨56, "DU/2016/996"⟩, ⟨56, "DU/2016/1020"⟩, ⟨57, "DU/2015/1165"⟩, ⟨57, "DU/2016/542"⟩, ⟨57, "DU/2004/881"⟩, ⟨58, "DU/2012/1529"⟩, ⟨58, "DU/2016/1020"⟩, ⟨58, "DU/2005/114"⟩, ⟨59, "DU/2012/951"⟩, ⟨59, "DU/2014/1198"⟩, ⟨59, "DU/2006/1354"⟩, ⟨60, "DU/2006/1658"⟩, ⟨63, "DU/2015/1815"⟩, ⟨63, "DU/2006/1844"⟩, ⟨64, "DU/2015/1485"⟩, ⟨64, "DU/2016/266"⟩, ⟨64, "DU/2016/904"⟩, ⟨64, "DU/2007/590"⟩, ⟨65, "DU/2010/857"⟩, ⟨65, "DU/2012/441"⟩, ⟨65, "DU/2012/951"⟩, ⟨65, "DU/2016/1202"⟩, ⟨65, "DU/2007/1219"⟩, ⟨66, "DU/2016/831"⟩, ⟨66, "DU/2016/961"⟩, ⟨66, "DU/2008/1227"⟩, ⟨67, "DU/2016/615"⟩, ⟨67, "DU/2008/1459"⟩, ⟨68, "DU/2009/340"⟩, ⟨69, "DU/2009/504"⟩, ⟨72, "DU/2015/1045"⟩, ⟨72, "DU/2015/1777"⟩, ⟨72, "DU/2016/266"⟩, ⟨72, "DU/2009/700"⟩, ⟨73, "DU/2010/489"⟩, ⟨73, "DU/2012/951"⟩, ⟨74, "DU/2016/904"⟩, ⟨74, "DU/2016/960"⟩, ⟨74, "DU/2010/523"⟩, ⟨75, "DU/2010/616"⟩, ⟨76, "DU/2015/1045"⟩, ⟨76, "DU/2015/1777"⟩, ⟨76, "DU/2015/2281"⟩, ⟨76, "DU/2016/903"⟩, ⟨76, "DU/2010/675"⟩, ⟨77, "DU/2015/1777"⟩, ⟨77, "DU/2010/963"⟩, ⟨78, "DU/2015/1926"⟩, ⟨78, "DU/2016/266"⟩, ⟨79, "DU/2011/112"⟩, ⟨80, "DU/2016/266"⟩, ⟨81, "DU/2011/789"⟩, ⟨82, "DU/2012/1529"⟩, ⟨83, "DU/2013/1304"⟩, ⟨84, "DU/2014/897"⟩, ⟨85, "DU/2014/1200"⟩, ⟨85, "DU/2015/151"⟩, ⟨86, "DU/2015/1265"⟩, ⟨86, "DU/2015/1753"⟩, ⟨86, "DU/2016/266"⟩, ⟨87, "DU/2015/1777"⟩, ⟨87, "DU/2016/1020"⟩, ⟨96, "DU/1974/141"⟩, ⟨97, "DU/2014/1199"⟩, ⟨97, "DU/2015/211"⟩, ⟨97, "DU/2015/1220"⟩, ⟨97, "DU/2016/34"⟩, ⟨97, "DU/2008/1505"⟩, ⟨100, "DU/1974/141"⟩, ⟨101, "DU/2008/1505"⟩, ⟨105, "DU/2015/1960"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/543"⟩, ⟨5, "DU/2015/2126"⟩, ⟨9, "DU/2016/21"⟩, ⟨10, "DU/2015/520"⟩, ⟨13, "DU/2015/355"⟩, ⟨16, "DU/2014/1402"⟩, ⟨17, "DU/2013/934"⟩, ⟨24, "DU/2016/290"⟩, ⟨25, "DU/2015/641"⟩, ⟨26, "DU/2015/2071"⟩, ⟨27, "DU/2013/763"⟩, ⟨28, "DU/2016/250"⟩, ⟨29, "DU/2012/1137"⟩, ⟨30, "DU/2015/1774"⟩, ⟨31, "DU/2014/1946"⟩, ⟨32, "DU/2016/552"⟩, ⟨32, "DU/2001/298"⟩, ⟨33, "DU/2016/672"⟩, ⟨34, "DU/2015/139"⟩, ⟨35, "DU/2013/966"⟩, ⟨36, "DU/2014/150"⟩, ⟨37, "DU/2015/469"⟩, ⟨37, "DU/2016/352"⟩, ⟨37, "DU/2001/1229"⟩, ⟨39, "DU/2015/1100"⟩, ⟨40, "DU/2014/711"⟩, ⟨41, "DU/2014/510"⟩, ⟨42, "DU/2016/778"⟩, ⟨54, "DU/2015/1297"⟩, ⟨55, "DU/2015/2031"⟩, ⟨56, "DU/2015/2164"⟩, ⟨56, "DU/2004/177"⟩, ⟨57, "DU/2014/883"⟩, ⟨58, "DU/2013/168"⟩, ⟨59, "DU/2012/90"⟩, ⟨60, "DU/2016/383"⟩, ⟨63, "DU/2015/833"⟩, ⟨64, "DU/2013/1166"⟩, ⟨65, "DU/2010/133"⟩, ⟨66, "DU/2016/353"⟩, ⟨67, "DU/2014/712"⟩, ⟨68, "DU/2015/2143"⟩, ⟨69, "DU/2015/2139"⟩, ⟨72, "DU/2014/1501"⟩, ⟨74, "DU/2016/713"⟩, ⟨75, "DU/2016/900"⟩, ⟨76, "DU/2015/880"⟩, ⟨77, "DU/2015/966"⟩, ⟨78, "DU/2015/1229"⟩, ⟨78, "DU/2010/1496"⟩, ⟨80, "DU/2015/2167"⟩, ⟨80, "DU/2015/2359"⟩, ⟨80, "DU/2011/551"⟩, ⟨82, "DU/2016/1113"⟩, ⟨83, "DU/2015/1865"⟩, ⟨96, "DU/2014/1502"⟩, ⟨97, "DU/2014/1111"⟩, ⟨97, "DU/2015/1269"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1250

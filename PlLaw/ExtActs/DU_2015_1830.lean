import PlLaw.Ext

/-! DU/2015/1830: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1830
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/282" => .obowiazujacy
  | "DU/1936/283" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/282" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/501" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/404" => .uchylony
  | "DU/2008/271" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1474" => .uchylony
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/964" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/992" => .obowiazujacy
  | "DU/2010/996" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/408" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1137" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1030" => .uchylony
  | "DU/2013/1211" => .uchylony
  | "DU/2013/1450" => .uchylony
  | "DU/2013/290" => .uchylony
  | "DU/2013/403" => .obowiazujacy
  | "DU/2013/763" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2013/907" => .uchylony
  | "DU/2014/1079" => .uchylony
  | "DU/2014/121" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1414" => .uchylony
  | "DU/2014/1415" => .uchylony
  | "DU/2014/272" => .uchylony
  | "DU/2014/768" => .obowiazujacy
  | "DU/2014/773" => .obowiazujacy
  | "DU/2014/873" => .uchylony
  | "DU/2015/1013" => .obowiazujacy
  | "DU/2015/1014" => .uchylony
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/114" => .uchylony
  | "DU/2015/1199" => .obowiazujacy
  | "DU/2015/121" => .uchylony
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/1259" => .obowiazujacy
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/128" => .uchylony
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1357" => .obowiazujacy
  | "DU/2015/1401" => .uchylony
  | "DU/2015/1403" => .uchylony
  | "DU/2015/1433" => .uchylony
  | "DU/2015/149" => .uchylony
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1531" => .uchylony
  | "DU/2015/1582" => .obowiazujacy
  | "DU/2015/163" => .uchylony
  | "DU/2015/1639" => .obowiazujacy
  | "DU/2015/1642" => .obowiazujacy
  | "DU/2015/199" => .uchylony
  | "DU/2015/330" => .uchylony
  | "DU/2015/332" => .uchylony
  | "DU/2015/345" => .uchylony
  | "DU/2015/460" => .uchylony
  | "DU/2015/581" => .uchylony
  | "DU/2015/612" => .uchylony
  | "DU/2015/746" => .uchylony
  | "DU/2015/790" => .uchylony
  | "DU/2015/827" => .uchylony
  | "DU/2015/838" => .obowiazujacy
  | "DU/2015/859" => .uchylony
  | "DU/2015/875" => .obowiazujacy
  | "DU/2015/900" => .uchylony
  | "DU/2015/978" => .obowiazujacy
  | "DU/2015/990" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/403"⟩, ⟨18, "DU/1964/93"⟩, ⟨26, "DU/1936/282"⟩, ⟨29, "DU/1936/283"⟩, ⟨29, "DU/1997/554"⟩, ⟨29, "DU/2006/501"⟩, ⟨32, "DU/2015/1220"⟩, ⟨32, "DU/2015/1224"⟩, ⟨33, "DU/2014/773"⟩, ⟨36, "DU/1985/60"⟩, ⟨37, "DU/1990/462"⟩, ⟨40, "DU/1991/464"⟩, ⟨41, "DU/1993/34"⟩, ⟨42, "DU/1994/36"⟩, ⟨43, "DU/2015/1268"⟩, ⟨43, "DU/1994/214"⟩, ⟨44, "DU/2015/1322"⟩, ⟨44, "DU/1995/433"⟩, ⟨47, "DU/2015/1582"⟩, ⟨47, "DU/1996/32"⟩, ⟨50, "DU/2015/838"⟩, ⟨50, "DU/1996/3"⟩, ⟨54, "DU/1997/602"⟩, ⟨55, "DU/1997/939"⟩, ⟨57, "DU/1998/887"⟩, ⟨63, "DU/2000/1037"⟩, ⟨66, "DU/2001/906"⟩, ⟨66, "DU/2010/996"⟩, ⟨66, "DU/2014/768"⟩, ⟨67, "DU/2001/1381"⟩, ⟨71, "DU/2003/717"⟩, ⟨72, "DU/2003/1153"⟩, ⟨73, "DU/2003/1300"⟩, ⟨78, "DU/2003/2255"⟩, ⟨81, "DU/2004/593"⟩, ⟨91, "DU/2004/1291"⟩, ⟨92, "DU/2004/2135"⟩, ⟨95, "DU/2005/1111"⟩, ⟨96, "DU/2006/1121"⟩, ⟨99, "DU/2007/1378"⟩, ⟨103, "DU/2009/964"⟩, ⟨104, "DU/2009/1240"⟩, ⟨106, "DU/2012/1529"⟩, ⟨111, "DU/2012/855"⟩, ⟨112, "DU/2015/1201"⟩, ⟨112, "DU/2015/1639"⟩, ⟨112, "DU/2009/1540"⟩, ⟨113, "DU/2010/523"⟩, ⟨114, "DU/2010/992"⟩, ⟨114, "DU/2015/1013"⟩, ⟨115, "DU/2011/408"⟩, ⟨116, "DU/2011/696"⟩, ⟨120, "DU/2015/1045"⟩, ⟨120, "DU/2015/1199"⟩, ⟨120, "DU/2011/887"⟩, ⟨127, "DU/2011/1240"⟩, ⟨127, "DU/2015/779"⟩, ⟨127, "DU/2015/1642"⟩, ⟨128, "DU/2014/1916"⟩, ⟨128, "DU/2015/1764"⟩, ⟨128, "DU/2011/1175"⟩, ⟨129, "DU/2011/1385"⟩, ⟨135, "DU/2012/1529"⟩, ⟨136, "DU/2015/875"⟩, ⟨137, "DU/2015/978"⟩, ⟨137, "DU/2015/1259"⟩, ⟨137, "DU/2015/1513"⟩, ⟨138, "DU/2015/1322"⟩, ⟨139, "DU/2015/1348"⟩, ⟨140, "DU/2015/1357"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/2014/121"⟩, ⟨32, "DU/2015/827"⟩, ⟨32, "DU/1967/220"⟩, ⟨33, "DU/2013/1211"⟩, ⟨33, "DU/1974/282"⟩, ⟨36, "DU/2015/460"⟩, ⟨37, "DU/2014/1402"⟩, ⟨40, "DU/2015/1014"⟩, ⟨40, "DU/2015/1433"⟩, ⟨41, "DU/2015/1531"⟩, ⟨42, "DU/2015/330"⟩, ⟨43, "DU/2015/900"⟩, ⟨44, "DU/2015/746"⟩, ⟨47, "DU/2013/763"⟩, ⟨50, "DU/2014/1079"⟩, ⟨54, "DU/2012/1137"⟩, ⟨55, "DU/2015/128"⟩, ⟨56, "DU/2015/790"⟩, ⟨56, "DU/1997/882"⟩, ⟨57, "DU/2015/121"⟩, ⟨63, "DU/2013/1030"⟩, ⟨67, "DU/2008/271"⟩, ⟨71, "DU/2015/199"⟩, ⟨72, "DU/2013/290"⟩, ⟨74, "DU/2014/1414"⟩, ⟨74, "DU/2003/1750"⟩, ⟨78, "DU/2015/114"⟩, ⟨81, "DU/2015/163"⟩, ⟨82, "DU/2015/149"⟩, ⟨82, "DU/2004/1001"⟩, ⟨91, "DU/2007/404"⟩, ⟨92, "DU/2015/581"⟩, ⟨95, "DU/2015/1403"⟩, ⟨96, "DU/2014/272"⟩, ⟨99, "DU/2015/859"⟩, ⟨104, "DU/2013/885"⟩, ⟨105, "DU/2015/990"⟩, ⟨105, "DU/2009/1323"⟩, ⟨106, "DU/2009/1474"⟩, ⟨111, "DU/2013/1450"⟩, ⟨112, "DU/2015/612"⟩, ⟨113, "DU/2014/1415"⟩, ⟨116, "DU/2015/345"⟩, ⟨120, "DU/2015/332"⟩, ⟨128, "DU/2014/873"⟩, ⟨129, "DU/2015/1401"⟩, ⟨146, "DU/2013/907"⟩, ⟨146, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1830

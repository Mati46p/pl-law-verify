import PlLaw.Ext

/-! DU/2015/1045: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1045
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/18" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/2000" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/569" => .uchylony
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/1172" => .uchylony
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/1599" => .uchylony
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/236" => .uchylony
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1113" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2012/1356" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | "DU/2012/952" => .uchylony
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1235" => .uchylony
  | "DU/2013/1340" => .uchylony
  | "DU/2013/1381" => .uchylony
  | "DU/2013/1399" => .uchylony
  | "DU/2013/1457" => .uchylony
  | "DU/2013/1646" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/330" => .uchylony
  | "DU/2013/465" => .uchylony
  | "DU/2013/594" => .uchylony
  | "DU/2013/595" => .uchylony
  | "DU/2013/596" => .uchylony
  | "DU/2013/627" => .uchylony
  | "DU/2013/706" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2014/1025" => .uchylony
  | "DU/2014/1202" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1501" => .uchylony
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2014/849" => .uchylony
  | "DU/2014/94" => .uchylony
  | "DU/2015/155" => .uchylony
  | "DU/2015/163" => .uchylony
  | "DU/2015/211" => .obowiazujacy
  | "DU/2015/332" => .uchylony
  | "DU/2015/355" => .uchylony
  | "DU/2015/357" => .obowiazujacy
  | "DU/2015/45" => .uchylony
  | "DU/2015/513" => .uchylony
  | "DU/2015/529" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2015/626" => .uchylony
  | "DU/2015/693" => .obowiazujacy
  | "DU/2015/789" => .uchylony
  | "DU/2015/790" => .uchylony
  | "DU/2015/855" => .obowiazujacy
  | "DU/2015/86" => .uchylony
  | "DU/2015/880" => .uchylony
  | "DU/2015/990" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/95"⟩, ⟨19, "DU/1980/18"⟩, ⟨20, "DU/1982/230"⟩, ⟨31, "DU/2015/211"⟩, ⟨31, "DU/1983/207"⟩, ⟨45, "DU/2014/40"⟩, ⟨45, "DU/1984/268"⟩, ⟨66, "DU/2015/529"⟩, ⟨66, "DU/1990/179"⟩, ⟨67, "DU/2014/1822"⟩, ⟨67, "DU/2015/529"⟩, ⟨67, "DU/1990/462"⟩, ⟨68, "DU/1991/31"⟩, ⟨99, "DU/1991/400"⟩, ⟨100, "DU/1991/425"⟩, ⟨101, "DU/2013/1646"⟩, ⟨101, "DU/1992/428"⟩, ⟨102, "DU/1994/591"⟩, ⟨105, "DU/1996/622"⟩, ⟨114, "DU/1996/703"⟩, ⟨115, "DU/1997/43"⟩, ⟨116, "DU/1997/602"⟩, ⟨120, "DU/1997/753"⟩, ⟨122, "DU/1998/578"⟩, ⟨140, "DU/1998/576"⟩, ⟨141, "DU/2011/1378"⟩, ⟨141, "DU/2000/718"⟩, ⟨142, "DU/2000/959"⟩, ⟨167, "DU/2014/1871"⟩, ⟨167, "DU/2000/985"⟩, ⟨170, "DU/2001/627"⟩, ⟨171, "DU/2002/1682"⟩, ⟨185, "DU/2015/693"⟩, ⟨185, "DU/2004/593"⟩, ⟨189, "DU/2004/880"⟩, ⟨213, "DU/2005/1398"⟩, ⟨214, "DU/2005/1538"⟩, ⟨215, "DU/2008/1227"⟩, ⟨216, "DU/2008/1458"⟩, ⟨217, "DU/2009/700"⟩, ⟨218, "DU/2009/1240"⟩, ⟨226, "DU/2010/675"⟩, ⟨227, "DU/2011/13"⟩, ⟨240, "DU/2011/112"⟩, ⟨243, "DU/2015/541"⟩, ⟨243, "DU/2011/151"⟩, ⟨244, "DU/2011/235"⟩, ⟨245, "DU/2015/357"⟩, ⟨245, "DU/2015/855"⟩, ⟨245, "DU/2011/814"⟩, ⟨255, "DU/2011/887"⟩, ⟨271, "DU/2011/789"⟩, ⟨271, "DU/2012/951"⟩, ⟨271, "DU/2014/40"⟩, ⟨272, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/594"⟩, ⟨19, "DU/2005/2000"⟩, ⟨20, "DU/2012/1356"⟩, ⟨31, "DU/2015/86"⟩, ⟨45, "DU/2013/1381"⟩, ⟨65, "DU/2011/1599"⟩, ⟨65, "DU/1985/138"⟩, ⟨66, "DU/2015/355"⟩, ⟨67, "DU/2014/1402"⟩, ⟨68, "DU/2014/849"⟩, ⟨99, "DU/2013/1340"⟩, ⟨100, "DU/2004/2572"⟩, ⟨101, "DU/2012/1113"⟩, ⟨102, "DU/2013/330"⟩, ⟨105, "DU/2013/1399"⟩, ⟨114, "DU/2009/569"⟩, ⟨115, "DU/2011/236"⟩, ⟨116, "DU/2012/1137"⟩, ⟨120, "DU/2012/952"⟩, ⟨121, "DU/2015/790"⟩, ⟨121, "DU/1997/882"⟩, ⟨122, "DU/2013/595"⟩, ⟨140, "DU/2013/596"⟩, ⟨141, "DU/2011/1172"⟩, ⟨142, "DU/2015/626"⟩, ⟨167, "DU/2013/706"⟩, ⟨170, "DU/2013/1232"⟩, ⟨171, "DU/2013/465"⟩, ⟨179, "DU/2015/513"⟩, ⟨179, "DU/2015/789"⟩, ⟨179, "DU/2003/1966"⟩, ⟨185, "DU/2015/163"⟩, ⟨189, "DU/2013/627"⟩, ⟨213, "DU/2014/1025"⟩, ⟨214, "DU/2014/94"⟩, ⟨215, "DU/2013/1235"⟩, ⟨216, "DU/2014/1202"⟩, ⟨217, "DU/2014/1501"⟩, ⟨218, "DU/2013/885"⟩, ⟨225, "DU/2015/990"⟩, ⟨225, "DU/2009/1323"⟩, ⟨226, "DU/2015/880"⟩, ⟨243, "DU/2015/155"⟩, ⟨244, "DU/2013/1457"⟩, ⟨245, "DU/2015/45"⟩, ⟨255, "DU/2015/332"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1045

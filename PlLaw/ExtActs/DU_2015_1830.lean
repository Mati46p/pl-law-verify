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
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1474" => .uchylony
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/964" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/992" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/408" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1357" => .obowiazujacy
  | "DU/2015/875" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/403"⟩, ⟨18, "DU/1964/93"⟩, ⟨26, "DU/1936/282"⟩, ⟨29, "DU/1936/283"⟩, ⟨36, "DU/1985/60"⟩, ⟨37, "DU/1990/462"⟩, ⟨40, "DU/1991/464"⟩, ⟨41, "DU/1993/34"⟩, ⟨42, "DU/1994/36"⟩, ⟨43, "DU/1994/214"⟩, ⟨44, "DU/1995/433"⟩, ⟨47, "DU/1996/32"⟩, ⟨50, "DU/1996/3"⟩, ⟨54, "DU/1997/602"⟩, ⟨55, "DU/1997/939"⟩, ⟨57, "DU/1998/887"⟩, ⟨63, "DU/2000/1037"⟩, ⟨66, "DU/2001/906"⟩, ⟨67, "DU/2001/1381"⟩, ⟨71, "DU/2003/717"⟩, ⟨72, "DU/2003/1153"⟩, ⟨73, "DU/2003/1300"⟩, ⟨78, "DU/2003/2255"⟩, ⟨81, "DU/2004/593"⟩, ⟨91, "DU/2004/1291"⟩, ⟨92, "DU/2004/2135"⟩, ⟨95, "DU/2005/1111"⟩, ⟨96, "DU/2006/1121"⟩, ⟨99, "DU/2007/1378"⟩, ⟨103, "DU/2009/964"⟩, ⟨104, "DU/2009/1240"⟩, ⟨114, "DU/2012/855"⟩, ⟨115, "DU/2009/1540"⟩, ⟨116, "DU/2010/523"⟩, ⟨117, "DU/2010/992"⟩, ⟨118, "DU/2011/408"⟩, ⟨119, "DU/2011/696"⟩, ⟨123, "DU/2011/887"⟩, ⟨130, "DU/2011/1240"⟩, ⟨131, "DU/2011/1175"⟩, ⟨132, "DU/2011/1385"⟩, ⟨138, "DU/2012/1529"⟩, ⟨139, "DU/2015/875"⟩, ⟨140, "DU/2015/978"⟩, ⟨141, "DU/2015/1322"⟩, ⟨142, "DU/2015/1348"⟩, ⟨143, "DU/2015/1357"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨32, "DU/1967/220"⟩, ⟨33, "DU/1974/282"⟩, ⟨56, "DU/1997/882"⟩, ⟨74, "DU/2003/1750"⟩, ⟨82, "DU/2004/1001"⟩, ⟨105, "DU/2009/1323"⟩, ⟨106, "DU/2009/1474"⟩, ⟨149, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1830

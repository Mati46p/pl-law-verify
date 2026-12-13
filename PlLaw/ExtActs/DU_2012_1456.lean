import PlLaw.Ext

/-! DU/2012/1456: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1456
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/66" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2006/674" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/1652" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/150" => .uchylony
  | "DU/2011/1634" => .uchylony
  | "DU/2011/1707" => .obowiazujacy
  | "DU/2011/431" => .uchylony
  | "DU/2011/585" => .obowiazujacy
  | "DU/2011/626" => .uchylony
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/721" => .uchylony
  | "DU/2011/903" => .obowiazujacy
  | "DU/2012/273" => .uchylony
  | "DU/2012/592" => .uchylony
  | "DU/2012/908" => .obowiazujacy
  | "DU/2012/931" => .uchylony
  | "DU/2012/95" => .obowiazujacy
  | "DU/2012/951" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2012/908"⟩, ⟨0, "DU/1994/163"⟩, ⟨1, "DU/2011/1707"⟩, ⟨1, "DU/2012/95"⟩, ⟨1, "DU/1997/152"⟩, ⟨5, "DU/1997/776"⟩, ⟨6, "DU/2011/1707"⟩, ⟨6, "DU/1999/1255"⟩, ⟨7, "DU/2000/306"⟩, ⟨11, "DU/2009/11"⟩, ⟨41, "DU/2009/1240"⟩, ⟨55, "DU/2009/1241"⟩, ⟨58, "DU/2010/1652"⟩, ⟨58, "DU/2011/585"⟩, ⟨61, "DU/2011/585"⟩, ⟨64, "DU/2011/903"⟩, ⟨67, "DU/2011/1039"⟩, ⟨67, "DU/2011/1707"⟩, ⟨69, "DU/1982/19"⟩, ⟨70, "DU/1982/19"⟩, ⟨71, "DU/1982/19"⟩, ⟨72, "DU/1982/19"⟩, ⟨74, "DU/2009/1240"⟩, ⟨75, "DU/2009/1240"⟩, ⟨77, "DU/2011/1707"⟩, ⟨85, "DU/2009/1240"⟩, ⟨99, "DU/2009/1240"⟩, ⟨102, "DU/2009/1240"⟩, ⟨103, "DU/2009/1240"⟩, ⟨121, "DU/2009/1240"⟩, ⟨124, "DU/2009/1240"⟩, ⟨127, "DU/2009/1240"⟩, ⟨130, "DU/2009/1240"⟩, ⟨133, "DU/2004/2135"⟩, ⟨134, "DU/2012/1016"⟩, ⟨135, "DU/2009/1240"⟩, ⟨138, "DU/2000/306"⟩, ⟨160, "DU/1994/36"⟩, ⟨161, "DU/1994/214"⟩, ⟨163, "DU/2009/1540"⟩, ⟨170, "DU/2012/951"⟩, ⟨170, "DU/1994/627"⟩, ⟨174, "DU/2011/654"⟩, ⟨177, "DU/2011/654"⟩, ⟨178, "DU/2011/654"⟩, ⟨179, "DU/2011/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/592"⟩, ⟨1, "DU/2011/1634"⟩, ⟨5, "DU/2011/721"⟩, ⟨6, "DU/2011/431"⟩, ⟨10, "DU/2008/415"⟩, ⟨10, "DU/2004/1001"⟩, ⟨11, "DU/2011/626"⟩, ⟨69, "DU/2006/674"⟩, ⟨74, "DU/2012/273"⟩, ⟨133, "DU/2008/1027"⟩, ⟨160, "DU/2004/66"⟩, ⟨160, "DU/2011/150"⟩, ⟨161, "DU/2004/67"⟩, ⟨170, "DU/2012/931"⟩, ⟨178, "DU/2005/2104"⟩, ⟨179, "DU/2005/2104"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1456

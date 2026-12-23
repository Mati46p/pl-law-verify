import PlLaw.Ext

/-! DU/2015/1960: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1960
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2011/430" => .uchylony
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/1059" => .uchylony
  | "DU/2013/1458" => .uchylony
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2015/1269" => .uchylony
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/525" => .uchylony
  | "DU/2015/812" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1255"⟩, ⟨0, "DU/1997/943"⟩, ⟨29, "DU/2011/654"⟩, ⟨29, "DU/2015/1348"⟩, ⟨29, "DU/1981/101"⟩, ⟨30, "DU/1997/348"⟩, ⟨37, "DU/2015/1690"⟩, ⟨37, "DU/2001/43"⟩, ⟨40, "DU/2007/1379"⟩, ⟨43, "DU/2009/206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/812"⟩, ⟨0, "DU/2015/1269"⟩, ⟨29, "DU/2011/430"⟩, ⟨30, "DU/2012/1059"⟩, ⟨37, "DU/2013/1458"⟩, ⟨43, "DU/2015/525"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1960

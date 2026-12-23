import PlLaw.Ext

/-! DU/2015/1069: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1069
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/25" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2011/551" => .uchylony
  | "DU/2012/1203" => .obowiazujacy
  | "DU/2014/1101" => .obowiazujacy
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/148" => .uchylony
  | "DU/2014/243" => .uchylony
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/277" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2012/1203"⟩, ⟨12, "DU/2014/1101"⟩, ⟨12, "DU/2015/277"⟩, ⟨12, "DU/2001/25"⟩, ⟨13, "DU/2014/827"⟩, ⟨13, "DU/2014/1198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2014/148"⟩, ⟨13, "DU/2014/243"⟩, ⟨13, "DU/2004/1800"⟩, ⟨14, "DU/2011/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1069

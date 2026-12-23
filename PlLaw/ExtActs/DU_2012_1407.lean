import PlLaw.Ext

/-! DU/2012/1407: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1407
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2006/993" => .uchylony
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/1447" => .uchylony
  | "DU/2011/768" => .obowiazujacy
  | "DU/2012/1101" => .obowiazujacy
  | "DU/2012/461" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/2012/1101"⟩, ⟨43, "DU/2010/1131"⟩, ⟨43, "DU/2011/768"⟩, ⟨72, "DU/2010/1427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/993"⟩, ⟨0, "DU/1974/85"⟩, ⟨36, "DU/2012/461"⟩, ⟨36, "DU/1967/220"⟩, ⟨40, "DU/2010/1447"⟩, ⟨40, "DU/2004/1807"⟩, ⟨85, "DU/1974/85"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1407

import PlLaw.Ext

/-! DU/1990/306: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_306
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1980/68" => .uchylony
  | "DU/1980/8" => .uchylony
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1989/435" => .uchylony
  | "DU/1989/436" => .uchylony
  | "DU/1990/138" => .uchylony
  | "DU/1990/153" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1990/198"⟩, ⟨63, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1990/138"⟩, ⟨4, "DU/1985/137"⟩, ⟨84, "DU/1990/153"⟩, ⟨84, "DU/1984/241"⟩, ⟨95, "DU/1980/8"⟩, ⟨95, "DU/1980/68"⟩, ⟨95, "DU/1980/111"⟩, ⟨95, "DU/1989/436"⟩, ⟨96, "DU/1989/435"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_306

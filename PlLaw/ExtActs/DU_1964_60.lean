import PlLaw.Ext

/-! DU/1964/60: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1964_60
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/308" => .uchylony
  | "DU/1959/434" => .uchylony
  | "DU/1964/59" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨2, "DU/1964/59"⟩, ⟨7, "DU/1964/59"⟩, ⟨12, "DU/1964/59"⟩, ⟨19, "DU/1964/59"⟩, ⟨21, "DU/1964/59"⟩, ⟨22, "DU/1964/59"⟩, ⟨23, "DU/1964/59"⟩, ⟨24, "DU/1964/59"⟩, ⟨26, "DU/1964/59"⟩, ⟨27, "DU/1964/59"⟩, ⟨28, "DU/1964/59"⟩, ⟨29, "DU/1964/59"⟩, ⟨30, "DU/1964/59"⟩, ⟨32, "DU/1964/59"⟩, ⟨33, "DU/1964/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1950/308"⟩, ⟨5, "DU/1950/308"⟩, ⟨6, "DU/1959/434"⟩, ⟨24, "DU/1950/308"⟩, ⟨29, "DU/1950/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_60

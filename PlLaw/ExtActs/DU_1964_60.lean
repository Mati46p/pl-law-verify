import PlLaw.Ext

/-! DU/1964/60: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1964_60
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/308" => .uchylony
  | "DU/1950/309" => .uchylony
  | "DU/1953/124" => .uchylony
  | "DU/1955/151" => .uchylony
  | "DU/1956/189" => .uchylony
  | "DU/1958/358" => .uchylony
  | "DU/1959/434" => .uchylony
  | "DU/1962/46" => .uchylony
  | "DU/1964/59" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1964/59"⟩, ⟨3, "DU/1964/59"⟩, ⟨8, "DU/1964/59"⟩, ⟨14, "DU/1964/59"⟩, ⟨22, "DU/1964/59"⟩, ⟨24, "DU/1964/59"⟩, ⟨25, "DU/1964/59"⟩, ⟨26, "DU/1964/59"⟩, ⟨27, "DU/1964/59"⟩, ⟨29, "DU/1964/59"⟩, ⟨30, "DU/1964/59"⟩, ⟨31, "DU/1964/59"⟩, ⟨32, "DU/1964/59"⟩, ⟨33, "DU/1964/59"⟩, ⟨35, "DU/1964/59"⟩, ⟨36, "DU/1964/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1950/308"⟩, ⟨5, "DU/1953/124"⟩, ⟨6, "DU/1950/309"⟩, ⟨6, "DU/1950/308"⟩, ⟨7, "DU/1959/434"⟩, ⟨10, "DU/1955/151"⟩, ⟨10, "DU/1956/189"⟩, ⟨10, "DU/1958/358"⟩, ⟨10, "DU/1962/46"⟩, ⟨27, "DU/1950/308"⟩, ⟨32, "DU/1950/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_60

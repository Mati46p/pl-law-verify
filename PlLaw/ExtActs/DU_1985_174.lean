import PlLaw.Ext

/-! DU/1985/174: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_174
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/51" => .uchylony
  | "DU/1982/52" => .uchylony
  | "DU/1982/54" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/165" => .uchylony
  | "DU/1983/334" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := []

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1982/52"⟩, ⟨29, "DU/1982/55"⟩, ⟨40, "DU/1982/54"⟩, ⟨41, "DU/1982/55"⟩, ⟨58, "DU/1982/51"⟩, ⟨65, "DU/1983/165"⟩, ⟨70, "DU/1983/334"⟩, ⟨77, "DU/1982/52"⟩, ⟨79, "DU/1982/54"⟩, ⟨80, "DU/1982/55"⟩, ⟨81, "DU/1983/165"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_174

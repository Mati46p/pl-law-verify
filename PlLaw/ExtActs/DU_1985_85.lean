import PlLaw.Ext

/-! DU/1985/85: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_85
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/70" => .uchylony
  | "DU/1960/119" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1972/341" => .uchylony
  | "DU/1972/342" => .uchylony
  | "DU/1972/345" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/231" => .uchylony
  | "DU/1983/99" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1964/296"⟩, ⟨13, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/1959/70"⟩, ⟨24, "DU/1960/119"⟩, ⟨28, "DU/1972/341"⟩, ⟨32, "DU/1972/342"⟩, ⟨33, "DU/1972/345"⟩, ⟨34, "DU/1983/99"⟩, ⟨36, "DU/1974/231"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_85

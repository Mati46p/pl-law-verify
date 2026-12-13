import PlLaw.Ext

/-! DU/1982/145: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_145
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/40" => .uchylony
  | "DU/1967/55" => .uchylony
  | "DU/1969/98" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/316" => .uchylony
  | "DU/1975/183" => .uchylony
  | "DU/1975/91" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨274, "DU/1974/141"⟩, ⟨316, "DU/1982/125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨316, "DU/1964/40"⟩, ⟨316, "DU/1967/55"⟩, ⟨316, "DU/1969/98"⟩, ⟨316, "DU/1974/316"⟩, ⟨316, "DU/1975/91"⟩, ⟨316, "DU/1975/183"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_145

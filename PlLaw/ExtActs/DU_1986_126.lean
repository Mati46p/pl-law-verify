import PlLaw.Ext

/-! DU/1986/126: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1986_126
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/169" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/103" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/101" => .uchylony
  | "DU/1985/111" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1985/66" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/1985/100"⟩, ⟨32, "DU/1982/230"⟩, ⟨32, "DU/1984/184"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨24, "DU/1984/103"⟩, ⟨31, "DU/1959/169"⟩, ⟨31, "DU/1985/101"⟩, ⟨31, "DU/1985/111"⟩, ⟨33, "DU/1985/15"⟩, ⟨33, "DU/1985/66"⟩, ⟨34, "DU/1985/101"⟩, ⟨34, "DU/1985/111"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1986_126

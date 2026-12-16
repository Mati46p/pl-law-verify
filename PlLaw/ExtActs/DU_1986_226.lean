import PlLaw.Ext

/-! DU/1986/226: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1986_226
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/49" => .uchylony
  | "DU/1982/51" => .uchylony
  | "DU/1982/52" => .uchylony
  | "DU/1982/54" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1984/186" => .uchylony
  | "DU/1985/297" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := []

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1982/51"⟩, ⟨16, "DU/1982/52"⟩, ⟨48, "DU/1982/54"⟩, ⟨54, "DU/1982/55"⟩, ⟨72, "DU/1984/185"⟩, ⟨78, "DU/1984/186"⟩, ⟨88, "DU/1985/297"⟩, ⟨98, "DU/1964/49"⟩, ⟨100, "DU/1982/51"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1986_226

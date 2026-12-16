import PlLaw.Ext

/-! DU/1989/438: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_438
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/134" => .uchylony
  | "DU/1989/261" => .uchylony
  | "DU/1989/320" => .uchylony
  | "DU/1989/330" => .uchylony
  | "DU/1989/350" => .uchylony
  | "DU/1989/392" => .uchylony
  | "DU/1989/45" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := []

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/1989/261"⟩, ⟨18, "DU/1989/330"⟩, ⟨66, "DU/1989/45"⟩, ⟨66, "DU/1989/134"⟩, ⟨66, "DU/1989/320"⟩, ⟨66, "DU/1989/350"⟩, ⟨66, "DU/1989/392"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_438

import PlLaw.Ext

/-! DU/1991/371: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_371
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/241" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/436" => .uchylony
  | "DU/1990/153" => .uchylony
  | "DU/1990/16" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/35" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1987/123"⟩, ⟨28, "DU/1990/306"⟩, ⟨29, "DU/1987/123"⟩, ⟨29, "DU/1989/178"⟩, ⟨29, "DU/1990/198"⟩, ⟨29, "DU/1991/24"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/1990/153"⟩, ⟨28, "DU/1984/241"⟩, ⟨29, "DU/1985/98"⟩, ⟨29, "DU/1989/436"⟩, ⟨29, "DU/1990/16"⟩, ⟨29, "DU/1990/35"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_371

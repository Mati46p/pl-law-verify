import PlLaw.Ext

/-! DU/2004/885: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_885
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/158" => .uchylony
  | "DU/1991/178" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/169" => .uchylony
  | "DU/2003/1029" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/1991/179"⟩, ⟨74, "DU/1997/152"⟩, ⟨106, "DU/1991/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/1996/410"⟩, ⟨23, "DU/1989/158"⟩, ⟨29, "DU/1991/178"⟩, ⟨98, "DU/2001/169"⟩, ⟨103, "DU/2003/1029"⟩, ⟨105, "DU/1989/158"⟩, ⟨122, "DU/1989/158"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_885

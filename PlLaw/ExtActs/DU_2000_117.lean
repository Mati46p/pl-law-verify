import PlLaw.Ext

/-! DU/2000/117: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_117
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/341" => .uchylony
  | "DU/1996/113" => .uchylony
  | "DU/1997/1078" => .uchylony
  | "DU/1997/680" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1061" => .uchylony
  | "DU/1998/650" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1106" => .uchylony
  | "DU/1999/1178" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/639"⟩, ⟨0, "DU/1997/769"⟩, ⟨0, "DU/1998/668"⟩, ⟨4, "DU/1998/946"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/113"⟩, ⟨0, "DU/1997/680"⟩, ⟨0, "DU/1997/1078"⟩, ⟨0, "DU/1999/1106"⟩, ⟨0, "DU/1999/1178"⟩, ⟨4, "DU/1998/650"⟩, ⟨4, "DU/1998/1014"⟩, ⟨4, "DU/1998/1061"⟩, ⟨4, "DU/1992/341"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_117

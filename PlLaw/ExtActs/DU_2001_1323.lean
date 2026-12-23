import PlLaw.Ext

/-! DU/2001/1323: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1323
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/475" => .uchylony
  | "DU/2001/56" => .uchylony
  | "DU/2001/603" => .uchylony
  | "DU/2001/973" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1991/464"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/56"⟩, ⟨0, "DU/2001/475"⟩, ⟨0, "DU/2001/973"⟩, ⟨0, "DU/2001/1080"⟩, ⟨0, "DU/1995/1"⟩, ⟨11, "DU/2001/603"⟩, ⟨11, "DU/2001/1229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1323

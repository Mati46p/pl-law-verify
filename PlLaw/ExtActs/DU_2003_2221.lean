import PlLaw.Ext

/-! DU/2003/2221: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2221
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/19" => .uchylony
  | "DU/2001/44" => .obowiazujacy
  | "DU/2002/1238" => .uchylony
  | "DU/2002/2019" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨224, "DU/2001/44"⟩, ⟨245, "DU/2001/44"⟩, ⟨569, "DU/2002/2019"⟩, ⟨590, "DU/2001/44"⟩, ⟨697, "DU/2002/2019"⟩, ⟨697, "DU/2003/2221"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨569, "DU/2001/19"⟩, ⟨594, "DU/2002/1238"⟩, ⟨697, "DU/2001/19"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2221

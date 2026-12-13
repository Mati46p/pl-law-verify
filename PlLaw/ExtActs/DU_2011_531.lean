import PlLaw.Ext

/-! DU/2011/531: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_531
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2007/1186" => .uchylony
  | "DU/2010/1016" => .obowiazujacy
  | "DU/2010/1307" => .obowiazujacy
  | "DU/2010/594" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1037"⟩, ⟨6, "DU/1964/296"⟩, ⟨12, "DU/1997/769"⟩, ⟨23, "DU/2010/1016"⟩, ⟨23, "DU/2010/1307"⟩, ⟨23, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2007/1186"⟩, ⟨23, "DU/2010/594"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_531

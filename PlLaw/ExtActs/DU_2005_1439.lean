import PlLaw.Ext

/-! DU/2005/1439: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1439
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1955/314" => .uchylony
  | "DU/1956/43" => .uchylony
  | "DU/1957/42" => .uchylony
  | "DU/1980/18" => .obowiazujacy
  | "DU/1985/100" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/199" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1980/18"⟩, ⟨8, "DU/1980/18"⟩, ⟨8, "DU/1985/100"⟩, ⟨8, "DU/1989/178"⟩, ⟨8, "DU/1990/199"⟩, ⟨8, "DU/1998/1126"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/1955/314"⟩, ⟨8, "DU/1956/43"⟩, ⟨8, "DU/1957/42"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1439

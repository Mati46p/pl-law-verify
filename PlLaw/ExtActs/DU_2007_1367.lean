import PlLaw.Ext

/-! DU/2007/1367: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1367
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2000/1037"⟩, ⟨6, "DU/2000/1037"⟩, ⟨8, "DU/1996/561"⟩, ⟨9, "DU/1996/561"⟩, ⟨10, "DU/1996/561"⟩, ⟨11, "DU/1996/561"⟩, ⟨22, "DU/1996/561"⟩, ⟨23, "DU/1996/561"⟩, ⟨25, "DU/1996/561"⟩, ⟨28, "DU/1996/561"⟩, ⟨35, "DU/1997/348"⟩, ⟨43, "DU/2000/1037"⟩, ⟨46, "DU/2000/1037"⟩, ⟨47, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1367

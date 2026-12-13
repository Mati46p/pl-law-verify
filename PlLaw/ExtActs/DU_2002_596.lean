import PlLaw.Ext

/-! DU/2002/596: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_596
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1197" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2000/1041"⟩, ⟨7, "DU/2000/1158"⟩, ⟨7, "DU/2001/497"⟩, ⟨7, "DU/2001/1085"⟩, ⟨7, "DU/2001/1197"⟩, ⟨7, "DU/2001/1800"⟩, ⟨7, "DU/2002/253"⟩, ⟨8, "DU/2000/1158"⟩, ⟨8, "DU/2002/253"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_596

import PlLaw.Ext

/-! DU/2005/550: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_550
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/254" => .uchylony
  | "DU/1963/328" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/960" => .uchylony
  | "DU/2004/2532" => .uchylony
  | "DU/2005/115" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/447" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2005/115"⟩, ⟨14, "DU/2005/447"⟩, ⟨15, "DU/2005/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1963/328"⟩, ⟨0, "DU/1956/254"⟩, ⟨11, "DU/2001/960"⟩, ⟨11, "DU/1974/85"⟩, ⟨14, "DU/2004/2532"⟩, ⟨14, "DU/2000/960"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_550

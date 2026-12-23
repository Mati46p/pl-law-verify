import PlLaw.Ext

/-! DU/2000/581: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_581
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/58" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/390" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1226" => .obowiazujacy
  | "DU/1999/965" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/654"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1996/775"⟩, ⟨0, "DU/1997/507"⟩, ⟨0, "DU/1997/651"⟩, ⟨0, "DU/1997/741"⟩, ⟨0, "DU/1997/939"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1999/1226"⟩, ⟨12, "DU/1996/390"⟩, ⟨12, "DU/1997/943"⟩, ⟨12, "DU/1998/668"⟩, ⟨12, "DU/1999/965"⟩, ⟨12, "DU/1981/58"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/1121"⟩, ⟨0, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_581

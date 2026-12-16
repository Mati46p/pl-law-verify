import PlLaw.Ext

/-! DU/2000/354: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_354
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/414"⟩, ⟨0, "DU/1996/465"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1996/680"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1997/726"⟩, ⟨0, "DU/1998/118"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1999/412"⟩, ⟨0, "DU/1999/682"⟩, ⟨0, "DU/2000/136"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_354

import PlLaw.Ext

/-! DU/2002/1144: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1144
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/1042" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1042" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨0, "DU/1997/1042"⟩, ⟨0, "DU/1998/594"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/1126"⟩, ⟨0, "DU/1999/980"⟩, ⟨0, "DU/1999/1042"⟩, ⟨0, "DU/1999/1255"⟩, ⟨0, "DU/2000/555"⟩, ⟨0, "DU/2000/1099"⟩, ⟨0, "DU/2001/1800"⟩, ⟨0, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/489"⟩, ⟨0, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1144

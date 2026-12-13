import PlLaw.Ext

/-! DU/2001/969: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_969
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/729" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2001/602" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1997/152"⟩, ⟨1, "DU/1997/554"⟩, ⟨1, "DU/1998/668"⟩, ⟨1, "DU/1998/1115"⟩, ⟨1, "DU/1999/636"⟩, ⟨1, "DU/1999/729"⟩, ⟨1, "DU/2000/136"⟩, ⟨1, "DU/2000/698"⟩, ⟨1, "DU/2000/1037"⟩, ⟨1, "DU/2000/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/602"⟩, ⟨0, "DU/1996/410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_969

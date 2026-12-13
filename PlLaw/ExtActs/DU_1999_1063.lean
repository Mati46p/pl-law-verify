import PlLaw.Ext

/-! DU/1999/1063: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_1063
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/483" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/483"⟩, ⟨99, "DU/1997/602"⟩, ⟨99, "DU/1997/779"⟩, ⟨99, "DU/1997/1086"⟩, ⟨99, "DU/1998/668"⟩, ⟨99, "DU/1998/872"⟩, ⟨113, "DU/1995/433"⟩, ⟨113, "DU/1996/496"⟩, ⟨113, "DU/1997/31"⟩, ⟨113, "DU/1997/506"⟩, ⟨113, "DU/1997/678"⟩, ⟨113, "DU/1998/668"⟩, ⟨113, "DU/1999/964"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_1063

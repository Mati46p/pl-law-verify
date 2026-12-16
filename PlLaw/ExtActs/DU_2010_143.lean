import PlLaw.Ext

/-! DU/2010/143: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_143
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/433"⟩, ⟨53, "DU/1964/93"⟩, ⟨92, "DU/1966/151"⟩, ⟨93, "DU/1996/56"⟩, ⟨96, "DU/1997/943"⟩, ⟨97, "DU/2000/306"⟩, ⟨103, "DU/2004/1203"⟩, ⟨107, "DU/1981/101"⟩, ⟨145, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨102, "DU/2003/1750"⟩, ⟨145, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_143

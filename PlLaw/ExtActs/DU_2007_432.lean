import PlLaw.Ext

/-! DU/2007/432: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_432
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/206" => .uchylony
  | "DU/2003/2256" => .obowiazujacy
  | "DU/2005/71" => .obowiazujacy
  | "DU/2007/424" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1997/555"⟩, ⟨51, "DU/1998/1016"⟩, ⟨52, "DU/1998/1125"⟩, ⟨52, "DU/2001/1070"⟩, ⟨52, "DU/2003/2256"⟩, ⟨52, "DU/2005/71"⟩, ⟨53, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/206"⟩, ⟨0, "DU/1985/138"⟩, ⟨51, "DU/2007/424"⟩, ⟨62, "DU/2002/206"⟩, ⟨62, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_432

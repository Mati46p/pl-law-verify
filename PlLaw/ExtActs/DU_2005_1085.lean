import PlLaw.Ext

/-! DU/2005/1085: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1085
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/2002/1802" => .obowiazujacy
  | "DU/2002/206" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2256" => .obowiazujacy
  | "DU/2003/760" => .uchylony
  | "DU/2004/1264" => .obowiazujacy
  | "DU/2004/1954" => .obowiazujacy
  | "DU/2004/66" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2005/65" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/1264"⟩, ⟨0, "DU/2004/1954"⟩, ⟨0, "DU/2005/65"⟩, ⟨0, "DU/1994/36"⟩, ⟨16, "DU/2002/1802"⟩, ⟨16, "DU/2003/2256"⟩, ⟨19, "DU/1994/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/66"⟩, ⟨16, "DU/2002/206"⟩, ⟨16, "DU/1985/138"⟩, ⟨19, "DU/2004/67"⟩, ⟨24, "DU/2003/760"⟩, ⟨24, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1085

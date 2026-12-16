import PlLaw.Ext

/-! DU/2003/2124: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2124
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/627"⟩, ⟨27, "DU/1966/151"⟩, ⟨34, "DU/1985/60"⟩, ⟨37, "DU/1991/335"⟩, ⟨38, "DU/1992/86"⟩, ⟨49, "DU/1997/741"⟩, ⟨54, "DU/2001/627"⟩, ⟨55, "DU/2003/594"⟩, ⟨58, "DU/2003/721"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨39, "DU/1995/18"⟩, ⟨40, "DU/1995/420"⟩, ⟨50, "DU/1997/780"⟩, ⟨53, "DU/1999/802"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2124

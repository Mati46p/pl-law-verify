import PlLaw.Ext

/-! DU/2003/1759: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1759
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2001/925" => .uchylony
  | "DU/2002/1731" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨41, "DU/1992/86"⟩, ⟨42, "DU/2000/306"⟩, ⟨46, "DU/2001/1802"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/405"⟩, ⟨41, "DU/2000/654"⟩, ⟨46, "DU/2001/804"⟩, ⟨46, "DU/2001/925"⟩, ⟨46, "DU/2002/1731"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1759

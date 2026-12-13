import PlLaw.Ext

/-! DU/2005/954: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_954
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/982" => .uchylony
  | "DU/2003/2016" => .uchylony
  | "DU/2003/2124" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/1492" => .obowiazujacy
  | "DU/2004/2532" => .uchylony
  | "DU/2004/41" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨291, "DU/1991/335"⟩, ⟨294, "DU/1994/414"⟩, ⟨302, "DU/2001/1085"⟩, ⟨305, "DU/2003/717"⟩, ⟨305, "DU/2004/41"⟩, ⟨305, "DU/2004/1492"⟩, ⟨308, "DU/2003/721"⟩, ⟨308, "DU/2003/2124"⟩, ⟨316, "DU/2004/880"⟩, ⟨325, "DU/2004/880"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨291, "DU/2002/982"⟩, ⟨294, "DU/2003/2016"⟩, ⟨299, "DU/2004/2532"⟩, ⟨299, "DU/2000/960"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_954

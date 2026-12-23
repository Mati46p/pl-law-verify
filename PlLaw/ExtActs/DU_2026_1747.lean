import PlLaw.Ext

/-! DU/2026/1747: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1747
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2024/1826" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1202"⟩, ⟨1, "DU/2000/306"⟩, ⟨11, "DU/2006/1829"⟩, ⟨15, "DU/2024/1826"⟩, ⟨19, "DU/2009/1240"⟩, ⟨21, "DU/2000/959"⟩, ⟨23, "DU/2016/2259"⟩, ⟨25, "DU/2009/1240"⟩, ⟨34, "DU/2024/1826"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1747

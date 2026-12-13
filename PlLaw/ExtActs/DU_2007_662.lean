import PlLaw.Ext

/-! DU/2007/662: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_662
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2003/1117" => .uchylony
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2006/631" => .uchylony
  | "DU/2006/658" => .obowiazujacy
  | "DU/2006/877" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/658"⟩, ⟨0, "DU/2006/843"⟩, ⟨0, "DU/1994/83"⟩, ⟨5, "DU/1964/296"⟩, ⟨6, "DU/2001/508"⟩, ⟨14, "DU/2001/1402"⟩, ⟨14, "DU/2004/959"⟩, ⟨19, "DU/2003/1300"⟩, ⟨19, "DU/2006/877"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/631"⟩, ⟨6, "DU/2003/1117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_662

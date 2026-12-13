import PlLaw.Ext

/-! DU/2007/1287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1986/180" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/2002/1823" => .uchylony
  | "DU/2002/369" => .uchylony
  | "DU/2004/1688" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2007/125" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/91"⟩, ⟨4, "DU/1964/93"⟩, ⟨8, "DU/1964/296"⟩, ⟨23, "DU/2007/1280"⟩, ⟨24, "DU/2007/125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/369"⟩, ⟨23, "DU/2002/1823"⟩, ⟨23, "DU/2004/1808"⟩, ⟨24, "DU/2004/1688"⟩, ⟨24, "DU/1986/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1287

import PlLaw.Ext

/-! DU/2012/1081: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1081
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/2004/2224" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/572" => .uchylony
  | "DU/2012/742" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/2012/742"⟩, ⟨27, "DU/1991/425"⟩, ⟨28, "DU/2010/618"⟩, ⟨28, "DU/2011/654"⟩, ⟨28, "DU/2011/1092"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨26, "DU/2012/572"⟩, ⟨26, "DU/2005/1365"⟩, ⟨27, "DU/2004/2572"⟩, ⟨76, "DU/2004/2224"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1081

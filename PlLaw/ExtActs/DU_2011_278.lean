import PlLaw.Ext

/-! DU/2011/278: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_278
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2007/217" => .uchylony
  | "DU/2008/1051" => .uchylony
  | "DU/2008/1349" => .obowiazujacy
  | "DU/2008/849" => .uchylony
  | "DU/2009/105" => .obowiazujacy
  | "DU/2010/197" => .obowiazujacy
  | "DU/2010/744" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1349"⟩, ⟨0, "DU/2009/105"⟩, ⟨0, "DU/2010/197"⟩, ⟨35, "DU/2004/287"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/1051"⟩, ⟨0, "DU/2007/217"⟩, ⟨34, "DU/2008/849"⟩, ⟨34, "DU/2004/94"⟩, ⟨35, "DU/2010/744"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_278

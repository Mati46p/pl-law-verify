import PlLaw.Ext

/-! DU/2011/766: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_766
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/96" => .uchylony
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1947" => .uchylony
  | "DU/2007/276" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/1447" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/18"⟩, ⟨94, "DU/2000/1321"⟩, ⟨100, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/276"⟩, ⟨93, "DU/2005/1947"⟩, ⟨93, "DU/1994/96"⟩, ⟨99, "DU/2010/1447"⟩, ⟨99, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_766

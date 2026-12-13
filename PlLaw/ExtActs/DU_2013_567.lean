import PlLaw.Ext

/-! DU/2013/567: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_567
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/879" => .obowiazujacy
  | "DU/2012/1155" => .uchylony
  | "DU/2012/1265" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/21"⟩, ⟨0, "DU/2001/1371"⟩, ⟨89, "DU/2004/879"⟩, ⟨96, "DU/2003/2050"⟩, ⟨96, "DU/2004/2703"⟩, ⟨101, "DU/2003/2050"⟩, ⟨105, "DU/2003/2050"⟩, ⟨106, "DU/2003/2050"⟩, ⟨107, "DU/2003/2050"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1265"⟩, ⟨89, "DU/2012/1155"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_567

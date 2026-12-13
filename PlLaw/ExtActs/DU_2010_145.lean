import PlLaw.Ext

/-! DU/2010/145: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_145
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2006/1118" => .uchylony
  | "DU/2007/251" => .uchylony
  | "DU/2007/859" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/865" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨139, "DU/2001/627"⟩, ⟨147, "DU/2003/1152"⟩, ⟨148, "DU/2005/202"⟩, ⟨190, "DU/2007/859"⟩, ⟨194, "DU/2008/865"⟩, ⟨198, "DU/2008/1227"⟩, ⟨213, "DU/1994/414"⟩, ⟨223, "DU/2001/627"⟩, ⟨224, "DU/2001/627"⟩, ⟨229, "DU/2005/202"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/251"⟩, ⟨0, "DU/2001/628"⟩, ⟨139, "DU/2008/150"⟩, ⟨213, "DU/2006/1118"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_145

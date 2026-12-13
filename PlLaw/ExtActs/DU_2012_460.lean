import PlLaw.Ext

/-! DU/2012/460: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_460
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/94" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1664" => .obowiazujacy
  | "DU/2010/1657" => .obowiazujacy
  | "DU/2011/1263" => .uchylony
  | "DU/2011/695" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨65, "DU/1985/49"⟩, ⟨66, "DU/2003/789"⟩, ⟨67, "DU/2007/590"⟩, ⟨68, "DU/2008/1227"⟩, ⟨69, "DU/2009/1070"⟩, ⟨69, "DU/2009/1664"⟩, ⟨69, "DU/2010/1657"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/150"⟩, ⟨65, "DU/2011/1263"⟩, ⟨66, "DU/2007/94"⟩, ⟨69, "DU/2011/695"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_460

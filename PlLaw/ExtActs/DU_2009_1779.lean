import PlLaw.Ext

/-! DU/2009/1779: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1779
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1115" => .uchylony
  | "DU/2003/1116" => .uchylony
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2007/873" => .obowiazujacy
  | "DU/2008/1617" => .obowiazujacy
  | "DU/2009/988" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/27"⟩, ⟨9, "DU/1996/32"⟩, ⟨10, "DU/2007/873"⟩, ⟨10, "DU/2008/1617"⟩, ⟨10, "DU/2009/988"⟩, ⟨16, "DU/1997/741"⟩, ⟨19, "DU/2002/1679"⟩, ⟨19, "DU/2004/2407"⟩, ⟨19, "DU/2005/1314"⟩, ⟨21, "DU/2007/873"⟩, ⟨22, "DU/2007/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1116"⟩, ⟨9, "DU/2003/1115"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1779

import PlLaw.Ext

/-! DU/2007/859: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_859
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2004/1956" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/902" => .uchylony
  | "DU/2007/251" => .uchylony
  | "DU/2007/287" => .uchylony
  | "DU/2007/427" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2007/587" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2007/587"⟩, ⟨3, "DU/2001/627"⟩, ⟨173, "DU/2001/1148"⟩, ⟨210, "DU/2007/493"⟩, ⟨210, "DU/2007/587"⟩, ⟨210, "DU/1991/335"⟩, ⟨211, "DU/1997/553"⟩, ⟨212, "DU/2001/627"⟩, ⟨216, "DU/2006/1635"⟩, ⟨216, "DU/2007/427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2006/902"⟩, ⟨3, "DU/2007/251"⟩, ⟨3, "DU/2001/628"⟩, ⟨10, "DU/2001/628"⟩, ⟨11, "DU/2001/628"⟩, ⟨12, "DU/2001/628"⟩, ⟨47, "DU/2001/628"⟩, ⟨210, "DU/2007/287"⟩, ⟨212, "DU/2006/902"⟩, ⟨220, "DU/2004/1956"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_859

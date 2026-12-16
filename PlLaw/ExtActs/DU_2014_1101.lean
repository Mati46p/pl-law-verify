import PlLaw.Ext

/-! DU/2014/1101: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1101
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨124, "DU/1991/335"⟩, ⟨125, "DU/2001/627"⟩, ⟨134, "DU/1995/78"⟩, ⟨138, "DU/1997/348"⟩, ⟨139, "DU/2001/25"⟩, ⟨139, "DU/2001/627"⟩, ⟨140, "DU/2001/1085"⟩, ⟨141, "DU/2004/880"⟩, ⟨146, "DU/2006/1635"⟩, ⟨147, "DU/2007/493"⟩, ⟨186, "DU/1960/168"⟩, ⟨199, "DU/2001/1148"⟩, ⟨201, "DU/2008/865"⟩, ⟨201, "DU/2001/627"⟩, ⟨202, "DU/2008/1227"⟩, ⟨217, "DU/2009/1070"⟩, ⟨218, "DU/2013/21"⟩, ⟨231, "DU/2006/1658"⟩, ⟨391, "DU/1991/335"⟩, ⟨391, "DU/2001/1085"⟩, ⟨391, "DU/2007/493"⟩, ⟨391, "DU/2009/1070"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1101

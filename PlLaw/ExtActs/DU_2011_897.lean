import PlLaw.Ext

/-! DU/2011/897: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_897
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2005/1495" => .uchylony
  | "DU/2005/2008" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/287" => .uchylony
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2010/1243" => .uchylony
  | "DU/2011/322" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/622"⟩, ⟨31, "DU/1991/335"⟩, ⟨32, "DU/2001/627"⟩, ⟨53, "DU/2006/1635"⟩, ⟨56, "DU/2007/493"⟩, ⟨56, "DU/2008/865"⟩, ⟨56, "DU/2008/1227"⟩, ⟨56, "DU/2011/322"⟩, ⟨57, "DU/2008/1227"⟩, ⟨60, "DU/2009/666"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/2008"⟩, ⟨31, "DU/2007/287"⟩, ⟨32, "DU/2008/150"⟩, ⟨33, "DU/2010/1243"⟩, ⟨33, "DU/2001/628"⟩, ⟨50, "DU/2005/1495"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_897

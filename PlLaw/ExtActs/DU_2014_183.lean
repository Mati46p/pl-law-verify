import PlLaw.Ext

/-! DU/2014/183: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_183
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2012/1101" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/270" => .uchylony
  | "DU/2012/749" => .uchylony
  | "DU/2013/235" => .uchylony
  | "DU/2013/267" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/565"⟩, ⟨36, "DU/1960/168"⟩, ⟨58, "DU/1997/926"⟩, ⟨100, "DU/2012/1101"⟩, ⟨100, "DU/2012/1529"⟩, ⟨100, "DU/2002/1270"⟩, ⟨127, "DU/2011/657"⟩, ⟨127, "DU/2011/1039"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/235"⟩, ⟨36, "DU/2013/267"⟩, ⟨58, "DU/2012/749"⟩, ⟨100, "DU/2012/270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_183

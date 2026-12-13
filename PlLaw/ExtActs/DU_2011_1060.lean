import PlLaw.Ext

/-! DU/2011/1060: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1060
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2004/631" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2007/621" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2009/666" => .obowiazujacy
  | "DU/2010/935" => .uchylony
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/586" => .obowiazujacy
  | "DU/2011/897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/1995/439"⟩, ⟨50, "DU/1960/168"⟩, ⟨63, "DU/2011/586"⟩, ⟨63, "DU/2002/1360"⟩, ⟨64, "DU/2001/627"⟩, ⟨67, "DU/2008/1227"⟩, ⟨71, "DU/2009/666"⟩, ⟨71, "DU/2011/897"⟩, ⟨71, "DU/2011/1016"⟩, ⟨80, "DU/1960/168"⟩, ⟨98, "DU/2005/1462"⟩, ⟨98, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨50, "DU/2000/1071"⟩, ⟨63, "DU/2010/935"⟩, ⟨64, "DU/2008/150"⟩, ⟨98, "DU/2004/631"⟩, ⟨98, "DU/2007/621"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1060

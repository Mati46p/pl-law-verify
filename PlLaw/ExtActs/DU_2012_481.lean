import PlLaw.Ext

/-! DU/2012/481: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_481
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1798" => .obowiazujacy
  | "DU/2002/1122" => .uchylony
  | "DU/2002/1825" => .obowiazujacy
  | "DU/2003/1452" => .obowiazujacy
  | "DU/2006/460" => .uchylony
  | "DU/2010/703" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1997/602"⟩, ⟨30, "DU/2001/1444"⟩, ⟨30, "DU/2001/1798"⟩, ⟨30, "DU/2002/1825"⟩, ⟨30, "DU/2003/1452"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨33, "DU/2002/1122"⟩, ⟨33, "DU/2006/460"⟩, ⟨33, "DU/2010/703"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_481

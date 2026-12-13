import PlLaw.Ext

/-! DU/2014/900: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_900
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2011/551" => .uchylony
  | "DU/2012/1059" => .uchylony
  | "DU/2012/1190" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | "DU/2013/1164" => .uchylony
  | "DU/2013/984" => .obowiazujacy
  | "DU/2014/457" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/984"⟩, ⟨0, "DU/2007/343"⟩, ⟨121, "DU/1997/348"⟩, ⟨139, "DU/2014/457"⟩, ⟨139, "DU/2006/1199"⟩, ⟨140, "DU/2012/951"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1190"⟩, ⟨121, "DU/2012/1059"⟩, ⟨139, "DU/2013/1164"⟩, ⟨140, "DU/2010/1496"⟩, ⟨140, "DU/2011/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_900

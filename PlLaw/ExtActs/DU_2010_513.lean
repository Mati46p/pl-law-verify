import PlLaw.Ext

/-! DU/2010/513: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_513
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/893" => .uchylony
  | "DU/2007/842" => .uchylony
  | "DU/2008/1342" => .uchylony
  | "DU/2008/271" => .uchylony
  | "DU/2008/976" => .obowiazujacy
  | "DU/2010/278" => .uchylony
  | "DU/2010/372" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/976"⟩, ⟨1, "DU/2001/1381"⟩, ⟨4, "DU/2004/287"⟩, ⟨9, "DU/2010/372"⟩, ⟨9, "DU/2004/625"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/893"⟩, ⟨1, "DU/2008/271"⟩, ⟨4, "DU/2007/842"⟩, ⟨9, "DU/2008/1342"⟩, ⟨9, "DU/2010/278"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_513

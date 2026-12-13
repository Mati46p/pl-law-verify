import PlLaw.Ext

/-! DU/2013/1014: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1014
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/272" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2004/2268" => .uchylony
  | "DU/2006/857" => .uchylony
  | "DU/2012/1173" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/758" => .uchylony
  | "DU/2013/934" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2012/1529"⟩, ⟨0, "DU/1984/272"⟩, ⟨1, "DU/1991/131"⟩, ⟨12, "DU/1997/884"⟩, ⟨15, "DU/2001/43"⟩, ⟨25, "DU/2001/1545"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1173"⟩, ⟨1, "DU/2013/934"⟩, ⟨12, "DU/2004/2268"⟩, ⟨15, "DU/2006/857"⟩, ⟨25, "DU/2013/758"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1014

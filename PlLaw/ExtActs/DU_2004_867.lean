import PlLaw.Ext

/-! DU/2004/867: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_867
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/418" => .obowiazujacy
  | "DU/1995/60" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2003/1839" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/60"⟩, ⟨0, "DU/1995/418"⟩, ⟨0, "DU/1996/719"⟩, ⟨0, "DU/1997/504"⟩, ⟨0, "DU/1997/690"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1997/1044"⟩, ⟨0, "DU/1999/243"⟩, ⟨0, "DU/1999/702"⟩, ⟨0, "DU/1999/778"⟩, ⟨0, "DU/2000/1315"⟩, ⟨0, "DU/2001/744"⟩, ⟨0, "DU/2003/962"⟩, ⟨0, "DU/2003/1839"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_867

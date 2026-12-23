import PlLaw.Ext

/-! DU/2011/676: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_676
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/2000/443" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2003/199" => .uchylony
  | "DU/2005/2" => .uchylony
  | "DU/2010/1395" => .obowiazujacy
  | "DU/2010/95" => .uchylony
  | "DU/2011/29" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/718"⟩, ⟨35, "DU/1996/350"⟩, ⟨36, "DU/1996/492"⟩, ⟨39, "DU/1997/938"⟩, ⟨40, "DU/2000/443"⟩, ⟨40, "DU/2002/1824"⟩, ⟨40, "DU/2010/1395"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2010/95"⟩, ⟨35, "DU/2011/29"⟩, ⟨36, "DU/2003/199"⟩, ⟨39, "DU/2005/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_676

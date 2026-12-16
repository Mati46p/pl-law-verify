import PlLaw.Ext

/-! DU/2013/1717: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1717
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2011/398" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨10, "DU/1994/36"⟩, ⟨13, "DU/1994/214"⟩, ⟨16, "DU/1997/934"⟩, ⟨79, "DU/1998/887"⟩, ⟨154, "DU/1998/1118"⟩, ⟨170, "DU/2003/1153"⟩, ⟨173, "DU/2004/1205"⟩, ⟨177, "DU/2008/1507"⟩, ⟨206, "DU/2011/398"⟩, ⟨209, "DU/2005/565"⟩, ⟨213, "DU/2012/1529"⟩, ⟨287, "DU/1994/627"⟩, ⟨317, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨209, "DU/2001/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1717

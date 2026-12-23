import PlLaw.Ext

/-! DU/2014/496: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_496
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/804" => .obowiazujacy
  | "DU/2001/622" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2009/741" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | "DU/2012/400" => .uchylony
  | "DU/2013/1440" => .uchylony
  | "DU/2013/1717" => .obowiazujacy
  | "DU/2013/743" => .uchylony
  | "DU/2013/984" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/75"⟩, ⟨40, "DU/1994/537"⟩, ⟨41, "DU/1996/395"⟩, ⟨42, "DU/2013/984"⟩, ⟨42, "DU/1997/943"⟩, ⟨43, "DU/2013/1717"⟩, ⟨43, "DU/2013/1734"⟩, ⟨43, "DU/1998/1118"⟩, ⟨46, "DU/1999/804"⟩, ⟨49, "DU/2004/2135"⟩, ⟨55, "DU/2009/741"⟩, ⟨55, "DU/2011/622"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/400"⟩, ⟨40, "DU/2001/622"⟩, ⟨42, "DU/2013/743"⟩, ⟨43, "DU/2013/1440"⟩, ⟨49, "DU/2008/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_496

import PlLaw.Ext

/-! DU/2007/542: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_542
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2003/1304" => .obowiazujacy
  | "DU/2004/1845" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2006/674" => .uchylony
  | "DU/2007/95" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨51, "DU/2006/1600"⟩, ⟨51, "DU/2007/95"⟩, ⟨51, "DU/1982/19"⟩, ⟨66, "DU/2003/1304"⟩, ⟨73, "DU/2004/1845"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2572"⟩, ⟨51, "DU/2006/674"⟩, ⟨51, "DU/2006/1218"⟩, ⟨59, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_542

import PlLaw.Ext

/-! DU/2008/1370: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1370
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/437" => .uchylony
  | "DU/2007/984" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨3, "DU/1997/943"⟩, ⟨4, "DU/1998/576"⟩, ⟨9, "DU/2004/1206"⟩, ⟨35, "DU/2006/1658"⟩, ⟨35, "DU/2007/984"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2572"⟩, ⟨3, "DU/2007/437"⟩, ⟨4, "DU/2001/1590"⟩, ⟨12, "DU/2005/2104"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1370

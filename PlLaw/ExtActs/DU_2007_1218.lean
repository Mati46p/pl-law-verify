import PlLaw.Ext

/-! DU/2007/1218: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1218
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/733" => .obowiazujacy
  | "DU/2004/1492" => .obowiazujacy
  | "DU/2004/2408" => .obowiazujacy
  | "DU/2004/2603" => .uchylony
  | "DU/2005/1251" => .obowiazujacy
  | "DU/2005/266" => .uchylony
  | "DU/2006/1827" => .obowiazujacy
  | "DU/2007/437" => .uchylony
  | "DU/2007/732" => .obowiazujacy
  | "DU/2007/818" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/741"⟩, ⟨159, "DU/1990/95"⟩, ⟨160, "DU/2007/732"⟩, ⟨160, "DU/2007/818"⟩, ⟨160, "DU/1997/943"⟩, ⟨163, "DU/1998/576"⟩, ⟨164, "DU/1998/578"⟩, ⟨165, "DU/2001/733"⟩, ⟨169, "DU/2004/1492"⟩, ⟨169, "DU/2004/2408"⟩, ⟨169, "DU/2005/1251"⟩, ⟨169, "DU/2006/1827"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2603"⟩, ⟨159, "DU/2001/1591"⟩, ⟨160, "DU/2007/437"⟩, ⟨163, "DU/2001/1590"⟩, ⟨164, "DU/2001/1592"⟩, ⟨165, "DU/2005/266"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1218

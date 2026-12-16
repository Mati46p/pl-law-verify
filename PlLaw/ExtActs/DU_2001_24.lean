import PlLaw.Ext

/-! DU/2001/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/567" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2004/1492" => .obowiazujacy
  | "DU/2005/1315" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2013/1382" => .uchylony
  | "DU/2014/1381" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1484" => .uchylony
  | "DU/2015/1774" => .uchylony
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | "DU/2015/1892" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/24"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2001/1118"⟩, ⟨2, "DU/2004/1492"⟩, ⟨3, "DU/2005/1315"⟩, ⟨4, "DU/2005/1539"⟩, ⟨5, "DU/2015/1322"⟩, ⟨7, "DU/2001/24"⟩, ⟨8, "DU/2001/1118"⟩, ⟨9, "DU/2004/1492"⟩, ⟨10, "DU/2005/1315"⟩, ⟨11, "DU/2005/1539"⟩, ⟨12, "DU/2015/1322"⟩, ⟨15, "DU/1964/93"⟩, ⟨20, "DU/2005/1539"⟩, ⟨30, "DU/1994/388"⟩, ⟨36, "DU/2015/1777"⟩, ⟨36, "DU/1997/741"⟩, ⟨43, "DU/2014/1381"⟩, ⟨43, "DU/1994/567"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/1484"⟩, ⟨0, "DU/2015/1890"⟩, ⟨20, "DU/2013/1382"⟩, ⟨30, "DU/2015/1892"⟩, ⟨36, "DU/2015/1774"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_24

import PlLaw.Ext

/-! DU/2013/1238: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1238
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/695" => .uchylony
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/981"⟩, ⟨119, "DU/1997/348"⟩, ⟨138, "DU/1997/741"⟩, ⟨141, "DU/2001/627"⟩, ⟨148, "DU/2002/1007"⟩, ⟨149, "DU/2003/717"⟩, ⟨155, "DU/2007/493"⟩, ⟨155, "DU/2011/981"⟩, ⟨156, "DU/2008/1227"⟩, ⟨161, "DU/2011/981"⟩, ⟨164, "DU/2011/981"⟩, ⟨165, "DU/2013/21"⟩, ⟨167, "DU/2008/1227"⟩, ⟨197, "DU/1997/348"⟩, ⟨197, "DU/2003/717"⟩, ⟨197, "DU/2008/1227"⟩, ⟨197, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨152, "DU/2004/1807"⟩, ⟨164, "DU/2011/695"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1238

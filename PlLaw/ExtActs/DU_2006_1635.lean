import PlLaw.Ext

/-! DU/2006/1635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2026/1556" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1997/741"⟩, ⟨19, "DU/2000/1118"⟩, ⟨22, "DU/2005/1418"⟩, ⟨23, "DU/2006/1043"⟩, ⟨32, "DU/2017/1529"⟩, ⟨33, "DU/2001/627"⟩, ⟨34, "DU/2026/1556"⟩, ⟨98, "DU/2014/1741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨110, "DU/2000/960"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1635

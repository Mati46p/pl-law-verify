import PlLaw.Ext

/-! DU/2023/1506: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1506
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1265"⟩, ⟨18, "DU/1994/414"⟩, ⟨27, "DU/1997/348"⟩, ⟨31, "DU/1997/741"⟩, ⟨34, "DU/2001/627"⟩, ⟨35, "DU/2003/717"⟩, ⟨36, "DU/2008/1227"⟩, ⟨42, "DU/2018/317"⟩, ⟨47, "DU/2021/1093"⟩, ⟨133, "DU/2001/18"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1506

import PlLaw.Ext

/-! DU/2022/1: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2025/1302" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2003/2255"⟩, ⟨4, "DU/2003/2255"⟩, ⟨10, "DU/2013/1650"⟩, ⟨12, "DU/2006/1043"⟩, ⟨18, "DU/2008/1459"⟩, ⟨32, "DU/2001/627"⟩, ⟨33, "DU/2003/2255"⟩, ⟨34, "DU/2002/1204"⟩, ⟨36, "DU/2008/1459"⟩, ⟨79, "DU/1997/348"⟩, ⟨80, "DU/2025/1302"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1

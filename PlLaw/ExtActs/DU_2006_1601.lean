import PlLaw.Ext

/-! DU/2006/1601: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1601
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/2603" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/2257" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/844" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/721"⟩, ⟨42, "DU/1991/31"⟩, ⟨43, "DU/1997/741"⟩, ⟨44, "DU/2005/1462"⟩, ⟨44, "DU/2005/1604"⟩, ⟨44, "DU/2005/2257"⟩, ⟨44, "DU/2006/1043"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨42, "DU/2006/844"⟩, ⟨43, "DU/2004/2603"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1601

import PlLaw.Ext

/-! DU/2019/1608: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1608
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2019/1091" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1427" => .uchylony
  | "DU/2019/147" => .uchylony
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/161" => .uchylony
  | "DU/2019/235" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/125"⟩, ⟨0, "DU/2019/1091"⟩, ⟨0, "DU/2019/1556"⟩, ⟨0, "DU/1990/179"⟩, ⟨9, "DU/2019/125"⟩, ⟨9, "DU/2019/235"⟩, ⟨9, "DU/2019/1091"⟩, ⟨9, "DU/1990/462"⟩, ⟨15, "DU/2010/523"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/161"⟩, ⟨9, "DU/2019/147"⟩, ⟨15, "DU/2019/1427"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1608

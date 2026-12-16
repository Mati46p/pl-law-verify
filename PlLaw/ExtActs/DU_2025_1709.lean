import PlLaw.Ext

/-! DU/2025/1709: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1709
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2020/424" => .obowiazujacy
  | "DU/2020/425" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/424"⟩, ⟨30, "DU/2003/1300"⟩, ⟨37, "DU/2012/1512"⟩, ⟨50, "DU/2013/455"⟩, ⟨116, "DU/2015/1926"⟩, ⟨120, "DU/2020/425"⟩, ⟨148, "DU/2003/1300"⟩, ⟨148, "DU/2020/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1709

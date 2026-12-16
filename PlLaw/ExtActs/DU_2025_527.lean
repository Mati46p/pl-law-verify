import PlLaw.Ext

/-! DU/2025/527: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_527
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/717" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/717"⟩, ⟨16, "DU/2023/2029"⟩, ⟨17, "DU/2023/1688"⟩, ⟨31, "DU/2023/1597"⟩, ⟨32, "DU/2023/1890"⟩, ⟨38, "DU/2023/1688"⟩, ⟨38, "DU/2023/1890"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2018/1496"⟩, ⟨38, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_527

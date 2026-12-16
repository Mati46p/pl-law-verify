import PlLaw.Ext

/-! DU/2025/290: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_290
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2026/32" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/9"⟩, ⟨13, "DU/2022/1967"⟩, ⟨16, "DU/2022/2243"⟩, ⟨17, "DU/2024/859"⟩, ⟨26, "DU/1997/348"⟩, ⟨27, "DU/1997/348"⟩, ⟨28, "DU/1997/348"⟩, ⟨31, "DU/1997/348"⟩, ⟨33, "DU/2026/32"⟩, ⟨34, "DU/2026/32"⟩, ⟨35, "DU/2007/905"⟩, ⟨38, "DU/2022/1967"⟩, ⟨38, "DU/2024/859"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_290

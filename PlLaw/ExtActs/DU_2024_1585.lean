import PlLaw.Ext

/-! DU/2024/1585: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1585
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/2805" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1248" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/226" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/248" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨3, "DU/2024/232"⟩, ⟨3, "DU/2024/854"⟩, ⟨3, "DU/2024/1222"⟩, ⟨3, "DU/2024/1572"⟩, ⟨3, "DU/1992/86"⟩, ⟨6, "DU/2024/834"⟩, ⟨6, "DU/2024/1089"⟩, ⟨6, "DU/2024/1222"⟩, ⟨6, "DU/2024/1248"⟩, ⟨6, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/226"⟩, ⟨3, "DU/2023/2805"⟩, ⟨6, "DU/2024/248"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1585

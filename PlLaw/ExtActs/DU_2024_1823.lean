import PlLaw.Ext

/-! DU/2024/1823: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1823
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2019/229" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/489" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/125" => .uchylony
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/419" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2024/834"⟩, ⟨1, "DU/2024/1635"⟩, ⟨3, "DU/2024/1635"⟩, ⟨3, "DU/2000/1158"⟩, ⟨10, "DU/2019/2136"⟩, ⟨10, "DU/2000/306"⟩, ⟨28, "DU/2024/878"⟩, ⟨28, "DU/2024/1222"⟩, ⟨28, "DU/1974/141"⟩, ⟨33, "DU/2024/834"⟩, ⟨33, "DU/2016/2259"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2023/489"⟩, ⟨1, "DU/2019/229"⟩, ⟨3, "DU/2024/419"⟩, ⟨5, "DU/2019/229"⟩, ⟨28, "DU/2023/1465"⟩, ⟨33, "DU/2024/125"⟩, ⟨48, "DU/2019/229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1823

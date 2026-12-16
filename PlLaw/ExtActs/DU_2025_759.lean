import PlLaw.Ext

/-! DU/2025/759: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_759
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/2376" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1737" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/553" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨3, "DU/2015/478"⟩, ⟨17, "DU/2019/1532"⟩, ⟨41, "DU/2021/1093"⟩, ⟨52, "DU/2021/2376"⟩, ⟨61, "DU/2022/1967"⟩, ⟨64, "DU/2023/553"⟩, ⟨65, "DU/2023/1681"⟩, ⟨66, "DU/2023/1737"⟩, ⟨75, "DU/2023/1762"⟩, ⟨76, "DU/2021/1093"⟩, ⟨99, "DU/1997/348"⟩, ⟨99, "DU/2021/1093"⟩, ⟨99, "DU/2022/1967"⟩, ⟨99, "DU/2023/1681"⟩, ⟨99, "DU/2023/1762"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_759

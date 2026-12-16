import PlLaw.Ext

/-! DU/2025/637: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_637
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1410"⟩, ⟨127, "DU/1959/62"⟩, ⟨131, "DU/2004/2135"⟩, ⟨134, "DU/2011/654"⟩, ⟨135, "DU/2011/1039"⟩, ⟨136, "DU/2013/1635"⟩, ⟨140, "DU/2006/1410"⟩, ⟨145, "DU/2018/1115"⟩, ⟨146, "DU/2022/2705"⟩, ⟨153, "DU/2023/1972"⟩, ⟨158, "DU/2024/1221"⟩, ⟨184, "DU/1959/62"⟩, ⟨184, "DU/2011/1039"⟩, ⟨184, "DU/2022/2705"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_637

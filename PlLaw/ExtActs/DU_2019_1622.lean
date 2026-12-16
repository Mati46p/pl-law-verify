import PlLaw.Ext

/-! DU/2019/1622: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1622
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2023/1073" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/1302" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1998/1118"⟩, ⟨8, "DU/1997/348"⟩, ⟨8, "DU/2022/1"⟩, ⟨8, "DU/2021/2490"⟩, ⟨8, "DU/2022/1692"⟩, ⟨8, "DU/2022/1967"⟩, ⟨8, "DU/2022/2127"⟩, ⟨8, "DU/2023/1073"⟩, ⟨8, "DU/2023/1429"⟩, ⟨8, "DU/2024/859"⟩, ⟨8, "DU/2025/1302"⟩, ⟨41, "DU/1998/1118"⟩, ⟨41, "DU/1998/887"⟩, ⟨42, "DU/1994/214"⟩, ⟨43, "DU/1994/36"⟩, ⟨44, "DU/1991/24"⟩, ⟨92, "DU/2009/1240"⟩, ⟨93, "DU/2009/1240"⟩, ⟨95, "DU/2025/1302"⟩, ⟨97, "DU/2026/26"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1622

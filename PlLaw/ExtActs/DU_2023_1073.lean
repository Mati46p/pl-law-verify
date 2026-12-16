import PlLaw.Ext

/-! DU/2023/1073: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1073
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1073" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1246" => .obowiazujacy
  | "DU/2024/497" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1073"⟩, ⟨0, "DU/2024/1246"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2024/1246"⟩, ⟨41, "DU/2023/1429"⟩, ⟨41, "DU/2023/1672"⟩, ⟨41, "DU/2024/834"⟩, ⟨41, "DU/2024/858"⟩, ⟨41, "DU/2024/1243"⟩, ⟨41, "DU/1998/1118"⟩, ⟨48, "DU/1998/1118"⟩, ⟨49, "DU/2024/863"⟩, ⟨49, "DU/2024/1243"⟩, ⟨49, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨41, "DU/2023/1251"⟩, ⟨49, "DU/2024/497"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1073

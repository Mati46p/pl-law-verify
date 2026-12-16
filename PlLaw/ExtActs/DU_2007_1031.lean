import PlLaw.Ext

/-! DU/2007/1031: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1031
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2007/1031" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/406" => .uchylony
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/1031"⟩, ⟨1, "DU/2024/834"⟩, ⟨53, "DU/2023/1429"⟩, ⟨53, "DU/2023/1672"⟩, ⟨53, "DU/2024/834"⟩, ⟨53, "DU/2024/858"⟩, ⟨53, "DU/2024/1243"⟩, ⟨53, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/406"⟩, ⟨53, "DU/2023/1251"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1031

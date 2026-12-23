import PlLaw.Ext

/-! DU/2024/850: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_850
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/930" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2022/309" => .uchylony
  | "DU/2023/1124" => .uchylony
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2024/628" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1947"⟩, ⟨12, "DU/1999/930"⟩, ⟨18, "DU/2002/1178"⟩, ⟨22, "DU/2023/1285"⟩, ⟨22, "DU/2023/1723"⟩, ⟨22, "DU/2023/1843"⟩, ⟨22, "DU/2018/723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/615"⟩, ⟨12, "DU/2024/628"⟩, ⟨18, "DU/2022/309"⟩, ⟨22, "DU/2023/1124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_850

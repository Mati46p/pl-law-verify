import PlLaw.Ext

/-! DU/2024/1762: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1762
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2022/2666" => .uchylony
  | "DU/2022/807" => .obowiazujacy
  | "DU/2024/1530" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1756" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/11"⟩, ⟨0, "DU/2022/807"⟩, ⟨5, "DU/2024/1572"⟩, ⟨5, "DU/2024/1717"⟩, ⟨5, "DU/2024/1756"⟩, ⟨5, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2666"⟩, ⟨5, "DU/2024/1530"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1762

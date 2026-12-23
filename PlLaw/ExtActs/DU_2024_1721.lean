import PlLaw.Ext

/-! DU/2024/1721: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1721
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/702" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/361" => .uchylony
  | "DU/2024/375" => .uchylony
  | "DU/2024/628" => .uchylony
  | "DU/2024/850" => .obowiazujacy
  | "DU/2024/852" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/852"⟩, ⟨0, "DU/2024/1473"⟩, ⟨0, "DU/2004/535"⟩, ⟨37, "DU/1995/702"⟩, ⟨38, "DU/2024/850"⟩, ⟨38, "DU/2024/879"⟩, ⟨38, "DU/2024/1685"⟩, ⟨38, "DU/1999/930"⟩, ⟨41, "DU/2016/1947"⟩, ⟨42, "DU/2023/1598"⟩, ⟨42, "DU/2024/852"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/361"⟩, ⟨37, "DU/2024/375"⟩, ⟨38, "DU/2024/628"⟩, ⟨41, "DU/2023/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1721

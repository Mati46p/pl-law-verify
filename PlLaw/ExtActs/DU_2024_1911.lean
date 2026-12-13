import PlLaw.Ext

/-! DU/2024/1911: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1911
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/535" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1852" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1721" => .obowiazujacy
  | "DU/2024/1834" => .obowiazujacy
  | "DU/2024/361" => .uchylony
  | "DU/2024/852" => .obowiazujacy
  | "DU/2024/927" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/888"⟩, ⟨60, "DU/2024/852"⟩, ⟨60, "DU/2024/1473"⟩, ⟨60, "DU/2024/1721"⟩, ⟨60, "DU/2004/535"⟩, ⟨74, "DU/2023/1597"⟩, ⟨74, "DU/2023/1688"⟩, ⟨74, "DU/2023/1852"⟩, ⟨74, "DU/2023/2029"⟩, ⟨74, "DU/2024/1834"⟩, ⟨74, "DU/2013/21"⟩, ⟨77, "DU/2013/888"⟩, ⟨80, "DU/2023/1852"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/927"⟩, ⟨60, "DU/2024/361"⟩, ⟨74, "DU/2023/1587"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1911

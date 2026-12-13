import PlLaw.Ext

/-! DU/2023/1852: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1852
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2022/1113" => .uchylony
  | "DU/2022/1622" => .uchylony
  | "DU/2023/1469" => .uchylony
  | "DU/2023/1570" => .uchylony
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1658" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/888"⟩, ⟨48, "DU/1996/622"⟩, ⟨52, "DU/2023/1598"⟩, ⟨52, "DU/2004/535"⟩, ⟨59, "DU/2009/666"⟩, ⟨60, "DU/2023/1597"⟩, ⟨60, "DU/2023/1688"⟩, ⟨60, "DU/2013/21"⟩, ⟨72, "DU/2015/1688"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1658"⟩, ⟨48, "DU/2023/1469"⟩, ⟨52, "DU/2023/1570"⟩, ⟨59, "DU/2022/1113"⟩, ⟨60, "DU/2023/1587"⟩, ⟨72, "DU/2022/1622"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1852

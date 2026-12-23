import PlLaw.Ext

/-! DU/2023/1532: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1532
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/549" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2021/289" => .uchylony
  | "DU/2022/2516" => .uchylony
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/1093" => .uchylony
  | "DU/2023/1144" => .uchylony
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/756" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1030"⟩, ⟨21, "DU/2023/535"⟩, ⟨21, "DU/2023/803"⟩, ⟨21, "DU/2023/1030"⟩, ⟨21, "DU/1999/549"⟩, ⟨24, "DU/2023/1030"⟩, ⟨24, "DU/2005/114"⟩, ⟨30, "DU/2005/1398"⟩, ⟨31, "DU/2023/1030"⟩, ⟨31, "DU/2010/1228"⟩, ⟨32, "DU/2018/5"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/2022/2516"⟩, ⟨24, "DU/2021/289"⟩, ⟨30, "DU/2023/1144"⟩, ⟨31, "DU/2023/756"⟩, ⟨32, "DU/2023/1093"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1532

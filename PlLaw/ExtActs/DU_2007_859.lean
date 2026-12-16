import PlLaw.Ext

/-! DU/2007/859: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_859
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/1956" => .uchylony
  | "DU/2007/859" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1792" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1852" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2024/54" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1890"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/859"⟩, ⟨1, "DU/2023/1890"⟩, ⟨5, "DU/2023/1597"⟩, ⟨5, "DU/2023/1688"⟩, ⟨5, "DU/2023/1852"⟩, ⟨5, "DU/2023/2029"⟩, ⟨5, "DU/2001/627"⟩, ⟨5, "DU/2013/21"⟩, ⟨51, "DU/2001/627"⟩, ⟨155, "DU/1997/602"⟩, ⟨175, "DU/2023/1963"⟩, ⟨175, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1792"⟩, ⟨5, "DU/2024/54"⟩, ⟨5, "DU/2023/1587"⟩, ⟨155, "DU/2023/1047"⟩, ⟨175, "DU/2022/1124"⟩, ⟨217, "DU/2004/1956"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_859

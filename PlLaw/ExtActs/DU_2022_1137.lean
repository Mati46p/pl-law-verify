import PlLaw.Ext

/-! DU/2022/1137: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1137
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2016/1155" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/2145" => .uchylony
  | "DU/2020/509" => .uchylony
  | "DU/2021/2349" => .obowiazujacy
  | "DU/2022/143" => .uchylony
  | "DU/2022/171" => .uchylony
  | "DU/2022/613" => .obowiazujacy
  | "DU/2022/761" => .uchylony
  | "DU/2022/931" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/974"⟩, ⟨0, "DU/2004/535"⟩, ⟨6, "DU/2022/613"⟩, ⟨6, "DU/2000/1250"⟩, ⟨9, "DU/2009/11"⟩, ⟨12, "DU/2015/1272"⟩, ⟨15, "DU/2016/1155"⟩, ⟨16, "DU/2020/1086"⟩, ⟨19, "DU/2021/2349"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/931"⟩, ⟨6, "DU/2020/509"⟩, ⟨9, "DU/2022/143"⟩, ⟨12, "DU/2020/2145"⟩, ⟨15, "DU/2022/761"⟩, ⟨16, "DU/2022/171"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1137

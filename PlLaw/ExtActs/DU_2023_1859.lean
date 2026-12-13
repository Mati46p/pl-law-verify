import PlLaw.Ext

/-! DU/2023/1859: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1859
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/398" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/762" => .uchylony
  | "DU/2003/594" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1130" => .obowiazujacy
  | "DU/2019/208" => .uchylony
  | "DU/2020/1135" => .uchylony
  | "DU/2022/2153" => .uchylony
  | "DU/2022/2190" => .uchylony
  | "DU/2022/2301" => .uchylony
  | "DU/2022/835" => .obowiazujacy
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/1497" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/650" => .obowiazujacy
  | "DU/2023/924" => .uchylony
  | "DU/2023/973" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/398"⟩, ⟨41, "DU/2023/605"⟩, ⟨41, "DU/2023/650"⟩, ⟨41, "DU/2001/1381"⟩, ⟨48, "DU/2003/594"⟩, ⟨49, "DU/2023/1489"⟩, ⟨49, "DU/2023/1688"⟩, ⟨49, "DU/2009/700"⟩, ⟨50, "DU/2016/2259"⟩, ⟨51, "DU/2018/1130"⟩, ⟨52, "DU/2022/835"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1135"⟩, ⟨41, "DU/2022/2301"⟩, ⟨48, "DU/2022/2153"⟩, ⟨49, "DU/2023/924"⟩, ⟨50, "DU/2023/973"⟩, ⟨51, "DU/2022/2190"⟩, ⟨52, "DU/2023/1497"⟩, ⟨88, "DU/2019/208"⟩, ⟨88, "DU/2001/762"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1859

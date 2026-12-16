import PlLaw.Ext

/-! DU/2025/1794: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1794
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2024/1688" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1650"⟩, ⟨109, "DU/2000/1118"⟩, ⟨113, "DU/2003/1176"⟩, ⟨148, "DU/2006/1043"⟩, ⟨153, "DU/2010/1427"⟩, ⟨161, "DU/2018/649"⟩, ⟨161, "DU/2013/1650"⟩, ⟨162, "DU/2018/1668"⟩, ⟨163, "DU/2022/583"⟩, ⟨165, "DU/2013/1650"⟩, ⟨172, "DU/2024/1688"⟩, ⟨179, "DU/2018/1000"⟩, ⟨183, "DU/2025/620"⟩, ⟨183, "DU/2013/1650"⟩, ⟨184, "DU/2025/621"⟩, ⟨214, "DU/2024/854"⟩, ⟨214, "DU/2000/1118"⟩, ⟨214, "DU/2010/1427"⟩, ⟨214, "DU/2018/1668"⟩, ⟨214, "DU/2024/1688"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1794

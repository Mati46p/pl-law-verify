import PlLaw.Ext

/-! DU/2023/1641: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1641
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/492" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/1188" => .uchylony
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/103" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1230" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/256" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/388" => .uchylony
  | "DU/2023/406" => .uchylony
  | "DU/2023/556" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1273"⟩, ⟨0, "DU/2023/1407"⟩, ⟨0, "DU/2023/1429"⟩, ⟨0, "DU/2009/1240"⟩, ⟨21, "DU/2023/1195"⟩, ⟨21, "DU/2023/1234"⟩, ⟨21, "DU/1996/492"⟩, ⟨22, "DU/2015/693"⟩, ⟨26, "DU/1998/1118"⟩, ⟨27, "DU/2020/568"⟩, ⟨28, "DU/2021/464"⟩, ⟨29, "DU/2022/583"⟩, ⟨49, "DU/2022/2687"⟩, ⟨49, "DU/2023/295"⟩, ⟨49, "DU/2023/556"⟩, ⟨49, "DU/2023/1234"⟩, ⟨49, "DU/2022/2243"⟩, ⟨49, "DU/2023/1113"⟩, ⟨53, "DU/2023/1429"⟩, ⟨53, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1270"⟩, ⟨21, "DU/2022/1188"⟩, ⟨22, "DU/2023/388"⟩, ⟨28, "DU/2023/406"⟩, ⟨29, "DU/2023/103"⟩, ⟨37, "DU/2023/256"⟩, ⟨53, "DU/2023/1230"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1641

import PlLaw.Ext

/-! DU/2024/1933: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1933
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/949" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2019/1287" => .obowiazujacy
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2024/1068" => .uchylony
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/152" => .uchylony
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/167" => .uchylony
  | "DU/2024/737" => .uchylony
  | "DU/2024/750" => .uchylony
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/854"⟩, ⟨0, "DU/2024/1473"⟩, ⟨0, "DU/1991/425"⟩, ⟨67, "DU/2024/858"⟩, ⟨67, "DU/2024/1572"⟩, ⟨67, "DU/2011/814"⟩, ⟨80, "DU/2011/1368"⟩, ⟨81, "DU/2024/854"⟩, ⟨81, "DU/2024/1562"⟩, ⟨81, "DU/2024/1635"⟩, ⟨81, "DU/2017/59"⟩, ⟨111, "DU/2017/60"⟩, ⟨111, "DU/2017/949"⟩, ⟨111, "DU/2017/2203"⟩, ⟨111, "DU/2018/2245"⟩, ⟨111, "DU/2019/1287"⟩, ⟨111, "DU/2022/1116"⟩, ⟨116, "DU/2018/2245"⟩, ⟨127, "DU/2022/1116"⟩, ⟨127, "DU/2023/2005"⟩, ⟨177, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/750"⟩, ⟨67, "DU/2024/152"⟩, ⟨80, "DU/2024/1068"⟩, ⟨81, "DU/2024/737"⟩, ⟨177, "DU/2024/167"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1933

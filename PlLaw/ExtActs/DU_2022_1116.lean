import PlLaw.Ext

/-! DU/2022/1116: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1116
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/949" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2432" => .obowiazujacy
  | "DU/2019/1287" => .obowiazujacy
  | "DU/2019/2248" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2021/1082" => .uchylony
  | "DU/2021/1672" => .uchylony
  | "DU/2021/1762" => .uchylony
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2021/1915" => .uchylony
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/1930" => .uchylony
  | "DU/2021/2445" => .uchylony
  | "DU/2021/305" => .uchylony
  | "DU/2021/4" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/646" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/690" => .uchylony
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/868" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/583"⟩, ⟨0, "DU/1991/425"⟩, ⟨35, "DU/2022/935"⟩, ⟨35, "DU/1982/19"⟩, ⟨38, "DU/2021/1901"⟩, ⟨38, "DU/2021/1927"⟩, ⟨38, "DU/2022/646"⟩, ⟨38, "DU/2022/655"⟩, ⟨41, "DU/2011/814"⟩, ⟨45, "DU/2022/655"⟩, ⟨45, "DU/2022/1079"⟩, ⟨45, "DU/2017/59"⟩, ⟨78, "DU/2017/60"⟩, ⟨78, "DU/2017/949"⟩, ⟨78, "DU/2017/2203"⟩, ⟨78, "DU/2018/2245"⟩, ⟨78, "DU/2019/1287"⟩, ⟨84, "DU/2017/2203"⟩, ⟨87, "DU/2018/2245"⟩, ⟨87, "DU/2018/2432"⟩, ⟨87, "DU/2019/534"⟩, ⟨87, "DU/2019/1287"⟩, ⟨87, "DU/2019/2248"⟩, ⟨87, "DU/2021/4"⟩, ⟨169, "DU/2009/1240"⟩, ⟨194, "DU/2022/830"⟩, ⟨194, "DU/2022/1079"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1915"⟩, ⟨35, "DU/2021/1762"⟩, ⟨38, "DU/2021/1672"⟩, ⟨38, "DU/2003/1966"⟩, ⟨41, "DU/2022/868"⟩, ⟨45, "DU/2021/1082"⟩, ⟨84, "DU/2021/1930"⟩, ⟨84, "DU/2021/2445"⟩, ⟨169, "DU/2021/305"⟩, ⟨194, "DU/2022/690"⟩, ⟨194, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1116

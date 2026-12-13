import PlLaw.Ext

/-! DU/2022/1715: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1715
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/212" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/162" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/735" => .uchylony
  | "DU/2022/1002" => .obowiazujacy
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/684" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/896" => .uchylony
  | "DU/2022/902" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2002/1204"⟩, ⟨7, "DU/2012/1529"⟩, ⟨24, "DU/2002/1112"⟩, ⟨26, "DU/2012/1529"⟩, ⟨27, "DU/1959/212"⟩, ⟨83, "DU/2021/2105"⟩, ⟨83, "DU/2022/24"⟩, ⟨83, "DU/2022/974"⟩, ⟨83, "DU/2022/1570"⟩, ⟨83, "DU/2018/646"⟩, ⟨110, "DU/2021/1491"⟩, ⟨110, "DU/2021/2052"⟩, ⟨110, "DU/2022/1301"⟩, ⟨110, "DU/1960/168"⟩, ⟨131, "DU/2018/646"⟩, ⟨247, "DU/1960/168"⟩, ⟨337, "DU/2022/902"⟩, ⟨337, "DU/2001/1198"⟩, ⟨365, "DU/2018/646"⟩, ⟨393, "DU/2022/1692"⟩, ⟨393, "DU/2009/1240"⟩, ⟨408, "DU/2002/1112"⟩, ⟨411, "DU/2022/1715"⟩, ⟨412, "DU/2022/1715"⟩, ⟨417, "DU/2022/1715"⟩, ⟨422, "DU/2021/2328"⟩, ⟨422, "DU/2022/1002"⟩, ⟨423, "DU/2022/684"⟩, ⟨423, "DU/2022/830"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2020/344"⟩, ⟨7, "DU/2022/896"⟩, ⟨24, "DU/2022/1235"⟩, ⟨83, "DU/2021/162"⟩, ⟨110, "DU/2021/735"⟩, ⟨393, "DU/2022/1634"⟩, ⟨408, "DU/2022/1235"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1715

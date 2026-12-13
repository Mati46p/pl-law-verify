import PlLaw.Ext

/-! DU/2023/1762: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1762
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/2376" => .obowiazujacy
  | "DU/2021/497" => .uchylony
  | "DU/2021/648" => .uchylony
  | "DU/2022/1385" => .uchylony
  | "DU/2022/2206" => .obowiazujacy
  | "DU/2022/2556" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/467" => .obowiazujacy
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1354" => .uchylony
  | "DU/2023/1385" => .uchylony
  | "DU/2023/1436" => .uchylony
  | "DU/2023/1450" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1719" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/344" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/877" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1597"⟩, ⟨0, "DU/2023/1681"⟩, ⟨0, "DU/2015/478"⟩, ⟨103, "DU/2018/2073"⟩, ⟨365, "DU/2023/1615"⟩, ⟨365, "DU/2023/1688"⟩, ⟨365, "DU/1989/163"⟩, ⟨366, "DU/1994/414"⟩, ⟨369, "DU/1997/348"⟩, ⟨395, "DU/2015/478"⟩, ⟨410, "DU/2023/1113"⟩, ⟨410, "DU/2023/1463"⟩, ⟨410, "DU/2023/1506"⟩, ⟨410, "DU/2023/1688"⟩, ⟨410, "DU/1997/741"⟩, ⟨410, "DU/2015/478"⟩, ⟨411, "DU/2022/2687"⟩, ⟨411, "DU/2023/877"⟩, ⟨411, "DU/2023/1506"⟩, ⟨411, "DU/2023/1688"⟩, ⟨411, "DU/2023/1719"⟩, ⟨411, "DU/2001/627"⟩, ⟨412, "DU/2004/2507"⟩, ⟨413, "DU/2022/2206"⟩, ⟨413, "DU/2014/1200"⟩, ⟨414, "DU/2018/2073"⟩, ⟨414, "DU/2023/1681"⟩, ⟨417, "DU/2023/1681"⟩, ⟨417, "DU/2021/234"⟩, ⟨423, "DU/2021/1093"⟩, ⟨424, "DU/2021/2376"⟩, ⟨424, "DU/2022/467"⟩, ⟨497, "DU/2023/1450"⟩, ⟨497, "DU/1982/210"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1436"⟩, ⟨365, "DU/2023/1752"⟩, ⟨366, "DU/2023/682"⟩, ⟨369, "DU/2022/1385"⟩, ⟨410, "DU/2023/344"⟩, ⟨411, "DU/2022/2556"⟩, ⟨412, "DU/2023/1354"⟩, ⟨413, "DU/2021/497"⟩, ⟨417, "DU/2023/1385"⟩, ⟨497, "DU/2021/648"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1762

import PlLaw.Ext

/-! DU/2022/2180: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2180
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2016/1155" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2021/1043" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1540" => .uchylony
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1993" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2022/111" => .uchylony
  | "DU/2022/1137" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/143" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2022/593" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/761" => .uchylony
  | "DU/2022/835" => .obowiazujacy
  | "DU/2022/931" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/86"⟩, ⟨96, "DU/1964/296"⟩, ⟨97, "DU/2022/1301"⟩, ⟨97, "DU/2022/1692"⟩, ⟨97, "DU/2022/1967"⟩, ⟨97, "DU/1966/151"⟩, ⟨98, "DU/2022/1846"⟩, ⟨98, "DU/1983/207"⟩, ⟨101, "DU/1991/350"⟩, ⟨146, "DU/1997/926"⟩, ⟨152, "DU/1998/930"⟩, ⟨161, "DU/2022/655"⟩, ⟨161, "DU/2000/959"⟩, ⟨164, "DU/2022/974"⟩, ⟨164, "DU/2022/1137"⟩, ⟨164, "DU/2022/1301"⟩, ⟨164, "DU/2022/1488"⟩, ⟨164, "DU/2022/1561"⟩, ⟨164, "DU/2004/535"⟩, ⟨170, "DU/2004/2135"⟩, ⟨171, "DU/2022/1137"⟩, ⟨171, "DU/2022/1488"⟩, ⟨171, "DU/2022/1967"⟩, ⟨171, "DU/2009/11"⟩, ⟨172, "DU/2022/1137"⟩, ⟨172, "DU/2022/1488"⟩, ⟨172, "DU/2016/1155"⟩, ⟨173, "DU/2022/655"⟩, ⟨173, "DU/2022/835"⟩, ⟨173, "DU/2018/723"⟩, ⟨174, "DU/2021/2105"⟩, ⟨184, "DU/2022/1265"⟩, ⟨189, "DU/2022/1488"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1800"⟩, ⟨96, "DU/2021/1805"⟩, ⟨97, "DU/2022/479"⟩, ⟨98, "DU/2021/1043"⟩, ⟨101, "DU/2021/1128"⟩, ⟨146, "DU/2021/1540"⟩, ⟨152, "DU/2021/1993"⟩, ⟨161, "DU/2022/111"⟩, ⟨164, "DU/2022/931"⟩, ⟨170, "DU/2021/1285"⟩, ⟨171, "DU/2022/143"⟩, ⟨172, "DU/2022/761"⟩, ⟨173, "DU/2022/593"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2180

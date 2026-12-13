import PlLaw.Ext

/-! DU/2023/803: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_803
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1996/42" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1795" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/648" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1043" => .uchylony
  | "DU/2021/1538" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1990" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1668" => .uchylony
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2151" => .uchylony
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2311" => .obowiazujacy
  | "DU/2022/2516" => .uchylony
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/672" => .uchylony
  | "DU/2023/165" => .uchylony
  | "DU/2023/221" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/259" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨3, "DU/1964/296"⟩, ⟨18, "DU/2022/2311"⟩, ⟨18, "DU/2022/2581"⟩, ⟨18, "DU/2022/2600"⟩, ⟨18, "DU/2023/289"⟩, ⟨18, "DU/2023/535"⟩, ⟨18, "DU/1971/114"⟩, ⟨19, "DU/2023/240"⟩, ⟨19, "DU/2023/535"⟩, ⟨19, "DU/1982/230"⟩, ⟨20, "DU/2022/1846"⟩, ⟨20, "DU/2022/2180"⟩, ⟨20, "DU/2023/326"⟩, ⟨20, "DU/1983/207"⟩, ⟨27, "DU/2022/1846"⟩, ⟨27, "DU/2022/2185"⟩, ⟨27, "DU/1989/163"⟩, ⟨37, "DU/2022/1726"⟩, ⟨37, "DU/2022/2311"⟩, ⟨37, "DU/2023/412"⟩, ⟨37, "DU/1991/444"⟩, ⟨38, "DU/1992/428"⟩, ⟨41, "DU/1996/42"⟩, ⟨44, "DU/2023/535"⟩, ⟨44, "DU/1999/549"⟩, ⟨53, "DU/2002/1270"⟩, ⟨54, "DU/2009/1240"⟩, ⟨55, "DU/2018/648"⟩, ⟨56, "DU/2023/641"⟩, ⟨56, "DU/2018/646"⟩, ⟨57, "DU/2023/553"⟩, ⟨67, "DU/2020/568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/775"⟩, ⟨3, "DU/2021/1805"⟩, ⟨18, "DU/2022/2151"⟩, ⟨19, "DU/2023/165"⟩, ⟨20, "DU/2021/1043"⟩, ⟨27, "DU/2021/1990"⟩, ⟨37, "DU/2022/672"⟩, ⟨38, "DU/2022/1668"⟩, ⟨41, "DU/2018/1795"⟩, ⟨44, "DU/2022/2516"⟩, ⟨53, "DU/2023/259"⟩, ⟨54, "DU/2022/1634"⟩, ⟨56, "DU/2023/221"⟩, ⟨57, "DU/2021/1538"⟩, ⟨57, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_803

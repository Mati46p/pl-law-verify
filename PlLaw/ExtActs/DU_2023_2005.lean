import PlLaw.Ext

/-! DU/2023/2005: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_2005
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2020/226" => .uchylony
  | "DU/2020/2400" => .uchylony
  | "DU/2021/1104" => .obowiazujacy
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2022/1648" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2230" => .uchylony
  | "DU/2022/2267" => .uchylony
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2597" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1400" => .uchylony
  | "DU/2023/1586" => .obowiazujacy
  | "DU/2023/1641" => .obowiazujacy
  | "DU/2023/1666" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2023/1718" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/1872" => .obowiazujacy
  | "DU/2023/406" => .uchylony
  | "DU/2023/475" => .uchylony
  | "DU/2023/74" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2023/900" => .uchylony
  | "DU/2023/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1672"⟩, ⟨0, "DU/2023/1718"⟩, ⟨0, "DU/2017/59"⟩, ⟨60, "DU/2023/1234"⟩, ⟨60, "DU/2023/1586"⟩, ⟨60, "DU/2023/1672"⟩, ⟨60, "DU/1982/19"⟩, ⟨69, "DU/2023/1234"⟩, ⟨69, "DU/1991/425"⟩, ⟨100, "DU/2023/1586"⟩, ⟨103, "DU/2022/1933"⟩, ⟨103, "DU/2022/2581"⟩, ⟨103, "DU/2023/1394"⟩, ⟨103, "DU/2023/1703"⟩, ⟨104, "DU/2023/185"⟩, ⟨104, "DU/2023/1234"⟩, ⟨104, "DU/2023/1672"⟩, ⟨104, "DU/2023/1718"⟩, ⟨104, "DU/2011/814"⟩, ⟨114, "DU/2011/1368"⟩, ⟨115, "DU/2023/1273"⟩, ⟨115, "DU/2015/222"⟩, ⟨116, "DU/2016/64"⟩, ⟨128, "DU/1991/425"⟩, ⟨130, "DU/1991/425"⟩, ⟨277, "DU/2017/2203"⟩, ⟨305, "DU/2023/1688"⟩, ⟨305, "DU/2018/1162"⟩, ⟨306, "DU/2023/1088"⟩, ⟨306, "DU/2023/1234"⟩, ⟨306, "DU/2023/1672"⟩, ⟨306, "DU/2023/1872"⟩, ⟨306, "DU/2018/1668"⟩, ⟨326, "DU/2023/1641"⟩, ⟨326, "DU/2021/464"⟩, ⟨327, "DU/2022/1116"⟩, ⟨330, "DU/2021/1104"⟩, ⟨330, "DU/2021/1901"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/900"⟩, ⟨60, "DU/2023/984"⟩, ⟨69, "DU/2022/2230"⟩, ⟨100, "DU/2022/2267"⟩, ⟨100, "DU/2003/1966"⟩, ⟨103, "DU/2022/1648"⟩, ⟨103, "DU/2004/1800"⟩, ⟨104, "DU/2022/2597"⟩, ⟨114, "DU/2023/1666"⟩, ⟨115, "DU/2023/475"⟩, ⟨116, "DU/2020/226"⟩, ⟨277, "DU/2023/1400"⟩, ⟨305, "DU/2023/74"⟩, ⟨306, "DU/2023/742"⟩, ⟨326, "DU/2023/406"⟩, ⟨330, "DU/2020/2400"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_2005

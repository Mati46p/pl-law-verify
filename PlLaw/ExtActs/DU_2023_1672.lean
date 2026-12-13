import PlLaw.Ext

/-! DU/2023/1672: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1672
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2020/2098" => .uchylony
  | "DU/2021/672" => .uchylony
  | "DU/2022/1730" => .obowiazujacy
  | "DU/2022/2267" => .uchylony
  | "DU/2022/2306" => .obowiazujacy
  | "DU/2022/2463" => .obowiazujacy
  | "DU/2022/2597" => .uchylony
  | "DU/2022/2666" => .uchylony
  | "DU/2022/301" => .uchylony
  | "DU/2022/498" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/103" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1093" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/1230" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1400" => .uchylony
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/1586" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1641" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/462" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2023/900" => .uchylony
  | "DU/2023/930" => .uchylony
  | "DU/2023/973" => .uchylony
  | "DU/2023/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1234"⟩, ⟨0, "DU/2023/1586"⟩, ⟨0, "DU/1982/19"⟩, ⟨20, "DU/1997/934"⟩, ⟨26, "DU/2023/1429"⟩, ⟨26, "DU/1998/887"⟩, ⟨31, "DU/2023/1429"⟩, ⟨31, "DU/1998/1118"⟩, ⟨32, "DU/1982/19"⟩, ⟨33, "DU/1982/19"⟩, ⟨34, "DU/1999/999"⟩, ⟨42, "DU/2000/1158"⟩, ⟨43, "DU/2009/800"⟩, ⟨44, "DU/2010/618"⟩, ⟨83, "DU/2023/185"⟩, ⟨83, "DU/2023/1234"⟩, ⟨83, "DU/2011/814"⟩, ⟨86, "DU/2017/59"⟩, ⟨96, "DU/2023/1532"⟩, ⟨96, "DU/2018/5"⟩, ⟨97, "DU/2018/1669"⟩, ⟨103, "DU/2023/1088"⟩, ⟨103, "DU/2023/1234"⟩, ⟨103, "DU/2018/1668"⟩, ⟨145, "DU/2019/534"⟩, ⟨156, "DU/2022/583"⟩, ⟨157, "DU/2022/1730"⟩, ⟨162, "DU/2022/2306"⟩, ⟨163, "DU/2022/2463"⟩, ⟨188, "DU/2023/1586"⟩, ⟨190, "DU/2017/2203"⟩, ⟨236, "DU/2023/1273"⟩, ⟨236, "DU/2023/1407"⟩, ⟨236, "DU/2023/1429"⟩, ⟨236, "DU/2023/1641"⟩, ⟨236, "DU/2009/1240"⟩, ⟨237, "DU/2023/295"⟩, ⟨237, "DU/2023/1598"⟩, ⟨237, "DU/1994/591"⟩, ⟨243, "DU/2016/2259"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/984"⟩, ⟨20, "DU/2023/930"⟩, ⟨26, "DU/2023/1230"⟩, ⟨31, "DU/2023/1251"⟩, ⟨34, "DU/2021/672"⟩, ⟨42, "DU/2023/462"⟩, ⟨43, "DU/2022/301"⟩, ⟨44, "DU/2022/498"⟩, ⟨83, "DU/2022/2597"⟩, ⟨86, "DU/2023/900"⟩, ⟨96, "DU/2023/1093"⟩, ⟨103, "DU/2023/742"⟩, ⟨145, "DU/2020/2098"⟩, ⟨156, "DU/2023/103"⟩, ⟨183, "DU/2022/2666"⟩, ⟨188, "DU/2022/2267"⟩, ⟨188, "DU/2003/1966"⟩, ⟨190, "DU/2023/1400"⟩, ⟨236, "DU/2023/1270"⟩, ⟨237, "DU/2023/120"⟩, ⟨243, "DU/2023/973"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1672

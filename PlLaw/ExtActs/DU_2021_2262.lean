import PlLaw.Ext

/-! DU/2021/2262: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2262
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2017/67" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1213" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2262" => .obowiazujacy
  | "DU/2021/275" => .uchylony
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2101" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2023/1145" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/1228" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/287" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/351" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/533" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/852" => .obowiazujacy
  | "DU/2023/991" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/852"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2021/2262"⟩, ⟨1, "DU/2023/852"⟩, ⟨10, "DU/2022/1812"⟩, ⟨10, "DU/2022/1933"⟩, ⟨10, "DU/2022/2185"⟩, ⟨10, "DU/2023/412"⟩, ⟨10, "DU/2023/825"⟩, ⟨10, "DU/2019/2019"⟩, ⟨12, "DU/2022/2581"⟩, ⟨12, "DU/2022/2640"⟩, ⟨12, "DU/2023/852"⟩, ⟨12, "DU/2007/331"⟩, ⟨13, "DU/2023/295"⟩, ⟨13, "DU/1994/591"⟩, ⟨52, "DU/2023/1145"⟩, ⟨52, "DU/2000/983"⟩, ⟨53, "DU/2023/412"⟩, ⟨53, "DU/2023/533"⟩, ⟨53, "DU/2023/588"⟩, ⟨53, "DU/2003/2221"⟩, ⟨54, "DU/2023/412"⟩, ⟨54, "DU/2004/386"⟩, ⟨55, "DU/2023/1228"⟩, ⟨55, "DU/2004/897"⟩, ⟨56, "DU/1993/211"⟩, ⟨78, "DU/2011/654"⟩, ⟨97, "DU/2023/803"⟩, ⟨97, "DU/1960/168"⟩, ⟨107, "DU/1960/168"⟩, ⟨161, "DU/2023/641"⟩, ⟨161, "DU/2023/803"⟩, ⟨161, "DU/2018/646"⟩, ⟨169, "DU/1960/168"⟩, ⟨170, "DU/1964/296"⟩, ⟨187, "DU/1960/168"⟩, ⟨210, "DU/1993/211"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/351"⟩, ⟨10, "DU/2022/1710"⟩, ⟨12, "DU/2021/275"⟩, ⟨13, "DU/2023/120"⟩, ⟨53, "DU/2022/2101"⟩, ⟨54, "DU/2023/287"⟩, ⟨56, "DU/2022/1233"⟩, ⟨78, "DU/2023/991"⟩, ⟨97, "DU/2023/775"⟩, ⟨161, "DU/2023/221"⟩, ⟨170, "DU/2021/1805"⟩, ⟨279, "DU/2020/1213"⟩, ⟨279, "DU/2017/67"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2262

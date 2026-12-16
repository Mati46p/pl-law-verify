import PlLaw.Ext

/-! DU/2001/639: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_639
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1903" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2023/1170" => .obowiazujacy
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1658" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1852" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/700" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/877" => .obowiazujacy
  | "DU/2024/236" => .uchylony
  | "DU/2024/312" => .uchylony
  | "DU/2024/54" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/877"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/639"⟩, ⟨1, "DU/2023/877"⟩, ⟨10, "DU/2001/627"⟩, ⟨18, "DU/2023/1597"⟩, ⟨18, "DU/2023/1688"⟩, ⟨18, "DU/2023/1852"⟩, ⟨18, "DU/2023/2029"⟩, ⟨18, "DU/2013/21"⟩, ⟨25, "DU/2023/1852"⟩, ⟨25, "DU/2013/888"⟩, ⟨27, "DU/2013/21"⟩, ⟨28, "DU/2023/1170"⟩, ⟨28, "DU/2018/646"⟩, ⟨28, "DU/2001/508"⟩, ⟨38, "DU/2013/21"⟩, ⟨51, "DU/1996/55"⟩, ⟨80, "DU/2013/21"⟩, ⟨81, "DU/2013/21"⟩, ⟨86, "DU/2013/21"⟩, ⟨101, "DU/2001/25"⟩, ⟨114, "DU/2023/2760"⟩, ⟨114, "DU/1997/926"⟩, ⟨118, "DU/2013/21"⟩, ⟨147, "DU/1997/926"⟩, ⟨152, "DU/2013/21"⟩, ⟨160, "DU/2013/21"⟩, ⟨187, "DU/2013/21"⟩, ⟨218, "DU/2013/21"⟩, ⟨221, "DU/2013/21"⟩, ⟨230, "DU/2013/21"⟩, ⟨231, "DU/2013/21"⟩, ⟨251, "DU/2013/21"⟩, ⟨252, "DU/2013/21"⟩, ⟨284, "DU/2013/21"⟩, ⟨286, "DU/1997/926"⟩, ⟨316, "DU/2013/21"⟩, ⟨325, "DU/1997/926"⟩, ⟨357, "DU/2023/1963"⟩, ⟨357, "DU/2001/1148"⟩, ⟨385, "DU/2023/803"⟩, ⟨385, "DU/1960/168"⟩, ⟨386, "DU/1997/926"⟩, ⟨423, "DU/2013/888"⟩, ⟨438, "DU/2013/888"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1903"⟩, ⟨10, "DU/2024/54"⟩, ⟨18, "DU/2023/1587"⟩, ⟨25, "DU/2023/1658"⟩, ⟨28, "DU/2024/236"⟩, ⟨51, "DU/2023/700"⟩, ⟨101, "DU/2024/312"⟩, ⟨114, "DU/2023/2383"⟩, ⟨357, "DU/2022/1124"⟩, ⟨385, "DU/2023/775"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_639

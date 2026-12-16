import PlLaw.Ext

/-! DU/2017/1491: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1491
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2017/1491" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2020/818" => .obowiazujacy
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/633" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1725" => .obowiazujacy
  | "DU/2022/1747" => .obowiazujacy
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/261" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/760" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2017/1491"⟩, ⟨1, "DU/2021/1901"⟩, ⟨2, "DU/2022/1079"⟩, ⟨4, "DU/2021/1901"⟩, ⟨5, "DU/2022/1079"⟩, ⟨16, "DU/2022/583"⟩, ⟨16, "DU/2007/590"⟩, ⟨20, "DU/2022/1079"⟩, ⟨20, "DU/2019/1572"⟩, ⟨24, "DU/2022/1692"⟩, ⟨24, "DU/2022/1725"⟩, ⟨24, "DU/2022/1747"⟩, ⟨24, "DU/2022/1768"⟩, ⟨24, "DU/2009/1240"⟩, ⟨26, "DU/2020/818"⟩, ⟨26, "DU/2022/1079"⟩, ⟨26, "DU/2014/1146"⟩, ⟨41, "DU/2022/1812"⟩, ⟨41, "DU/2019/2019"⟩, ⟨44, "DU/2021/2105"⟩, ⟨44, "DU/2021/2106"⟩, ⟨44, "DU/2022/1488"⟩, ⟨44, "DU/1994/591"⟩, ⟨49, "DU/2009/1240"⟩, ⟨50, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/633"⟩, ⟨1, "DU/2020/2400"⟩, ⟨4, "DU/2020/2400"⟩, ⟨16, "DU/2022/261"⟩, ⟨20, "DU/2022/760"⟩, ⟨24, "DU/2022/1634"⟩, ⟨41, "DU/2022/1710"⟩, ⟨44, "DU/2021/217"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1491

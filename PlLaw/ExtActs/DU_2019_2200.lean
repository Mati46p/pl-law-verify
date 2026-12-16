import PlLaw.Ext

/-! DU/2019/2200: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2200
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2349" => .obowiazujacy
  | "DU/2022/1125" => .uchylony
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1719" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/2745" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/259" => .uchylony
  | "DU/2023/285" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/2200"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2021/2105"⟩, ⟨1, "DU/2021/2349"⟩, ⟨1, "DU/2022/1265"⟩, ⟨1, "DU/2022/1301"⟩, ⟨1, "DU/2022/1719"⟩, ⟨1, "DU/2022/2180"⟩, ⟨2, "DU/2022/2707"⟩, ⟨4, "DU/2019/2200"⟩, ⟨5, "DU/2021/2105"⟩, ⟨5, "DU/2021/2349"⟩, ⟨5, "DU/2022/1265"⟩, ⟨5, "DU/2022/1301"⟩, ⟨5, "DU/2022/1719"⟩, ⟨5, "DU/2022/2180"⟩, ⟨6, "DU/2022/2707"⟩, ⟨12, "DU/1997/926"⟩, ⟨22, "DU/1991/350"⟩, ⟨23, "DU/2022/2640"⟩, ⟨23, "DU/2022/2745"⟩, ⟨23, "DU/2023/185"⟩, ⟨23, "DU/2023/326"⟩, ⟨23, "DU/2023/412"⟩, ⟨23, "DU/1992/86"⟩, ⟨36, "DU/2020/2320"⟩, ⟨41, "DU/2020/2320"⟩, ⟨58, "DU/2002/1270"⟩, ⟨59, "DU/2002/1270"⟩, ⟨102, "DU/2023/295"⟩, ⟨102, "DU/1994/591"⟩, ⟨106, "DU/1994/591"⟩, ⟨287, "DU/1964/296"⟩, ⟨321, "DU/2005/1398"⟩, ⟨322, "DU/1964/296"⟩, ⟨380, "DU/2022/1700"⟩, ⟨380, "DU/2022/2140"⟩, ⟨380, "DU/2023/240"⟩, ⟨380, "DU/2023/641"⟩, ⟨380, "DU/1974/141"⟩, ⟨442, "DU/2023/556"⟩, ⟨442, "DU/2023/588"⟩, ⟨442, "DU/2023/641"⟩, ⟨442, "DU/2016/1947"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2022/2651"⟩, ⟨22, "DU/2022/2647"⟩, ⟨23, "DU/2022/2587"⟩, ⟨36, "DU/2023/285"⟩, ⟨58, "DU/2023/259"⟩, ⟨102, "DU/2023/120"⟩, ⟨287, "DU/2021/1805"⟩, ⟨321, "DU/2022/1125"⟩, ⟨380, "DU/2022/1510"⟩, ⟨442, "DU/2023/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2200

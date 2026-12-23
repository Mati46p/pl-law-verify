import PlLaw.Ext

/-! DU/2021/1641: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1641
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2018/1668"⟩, ⟨17, "DU/2009/1240"⟩, ⟨26, "DU/2019/2019"⟩, ⟨32, "DU/1993/34"⟩, ⟨33, "DU/1991/493"⟩, ⟨33, "DU/1997/24"⟩, ⟨33, "DU/1997/539"⟩, ⟨34, "DU/2018/1668"⟩, ⟨36, "DU/1997/539"⟩, ⟨40, "DU/2017/59"⟩, ⟨40, "DU/1997/539"⟩, ⟨44, "DU/2022/1700"⟩, ⟨57, "DU/2001/508"⟩, ⟨58, "DU/1994/83"⟩, ⟨58, "DU/2001/1402"⟩, ⟨58, "DU/2003/1300"⟩, ⟨59, "DU/1983/173"⟩, ⟨60, "DU/2007/590"⟩, ⟨74, "DU/2005/565"⟩, ⟨95, "DU/1994/83"⟩, ⟨95, "DU/2003/1300"⟩, ⟨119, "DU/2018/1668"⟩, ⟨126, "DU/2018/1668"⟩, ⟨183, "DU/2005/565"⟩, ⟨221, "DU/1994/83"⟩, ⟨221, "DU/2003/1300"⟩, ⟨272, "DU/1994/83"⟩, ⟨272, "DU/2003/1300"⟩, ⟨272, "DU/2001/508"⟩, ⟨282, "DU/1960/168"⟩, ⟨283, "DU/2002/1270"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨337, "DU/2016/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1641

import PlLaw.Ext

/-! DU/2001/811: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_811
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2020/2021" => .uchylony
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1098" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/117" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1630" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2021/1899" => .uchylony
  | "DU/2021/1990" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2141" => .obowiazujacy
  | "DU/2021/2232" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2373" => .uchylony
  | "DU/2021/2389" => .obowiazujacy
  | "DU/2021/278" => .uchylony
  | "DU/2021/457" => .uchylony
  | "DU/2021/478" => .uchylony
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/735" => .uchylony
  | "DU/2022/138" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/84" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1718"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/811"⟩, ⟨1, "DU/2021/1718"⟩, ⟨15, "DU/2021/1718"⟩, ⟨15, "DU/2022/84"⟩, ⟨15, "DU/2004/880"⟩, ⟨65, "DU/2021/619"⟩, ⟨65, "DU/2021/1630"⟩, ⟨65, "DU/2021/2141"⟩, ⟨65, "DU/2021/2232"⟩, ⟨65, "DU/2018/1668"⟩, ⟨121, "DU/2022/24"⟩, ⟨121, "DU/2022/138"⟩, ⟨121, "DU/2006/1225"⟩, ⟨122, "DU/2006/1045"⟩, ⟨185, "DU/2021/1162"⟩, ⟨185, "DU/1974/141"⟩, ⟨194, "DU/2021/2389"⟩, ⟨194, "DU/2008/1227"⟩, ⟨343, "DU/2008/1227"⟩, ⟨426, "DU/1974/141"⟩, ⟨427, "DU/1974/141"⟩, ⟨530, "DU/2008/1227"⟩, ⟨728, "DU/2004/880"⟩, ⟨740, "DU/1989/163"⟩, ⟨745, "DU/1997/741"⟩, ⟨761, "DU/2021/1491"⟩, ⟨761, "DU/2021/2052"⟩, ⟨761, "DU/1960/168"⟩, ⟨774, "DU/2004/880"⟩, ⟨868, "DU/2021/1005"⟩, ⟨868, "DU/2021/1595"⟩, ⟨868, "DU/2021/2328"⟩, ⟨868, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/117"⟩, ⟨15, "DU/2021/1098"⟩, ⟨65, "DU/2021/478"⟩, ⟨121, "DU/2020/2021"⟩, ⟨122, "DU/2021/278"⟩, ⟨185, "DU/2020/1320"⟩, ⟨194, "DU/2021/2373"⟩, ⟨740, "DU/2021/1990"⟩, ⟨745, "DU/2021/1899"⟩, ⟨761, "DU/2021/735"⟩, ⟨868, "DU/2021/457"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_811

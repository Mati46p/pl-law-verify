import PlLaw.Ext

/-! DU/2024/1089: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1089
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/689" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/408" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/823" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2022/2463" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1641" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨29, "DU/1990/179"⟩, ⟨30, "DU/1990/462"⟩, ⟨31, "DU/1991/400"⟩, ⟨32, "DU/1991/464"⟩, ⟨33, "DU/1995/654"⟩, ⟨37, "DU/1997/776"⟩, ⟨40, "DU/1999/689"⟩, ⟨45, "DU/2001/627"⟩, ⟨46, "DU/2002/1922"⟩, ⟨47, "DU/2004/880"⟩, ⟨49, "DU/2006/1121"⟩, ⟨50, "DU/2006/1829"⟩, ⟨51, "DU/2008/1459"⟩, ⟨54, "DU/2011/408"⟩, ⟨57, "DU/2016/542"⟩, ⟨58, "DU/2017/1529"⟩, ⟨61, "DU/2017/1566"⟩, ⟨62, "DU/2018/1668"⟩, ⟨71, "DU/2018/2192"⟩, ⟨74, "DU/2019/534"⟩, ⟨75, "DU/2019/823"⟩, ⟨78, "DU/2020/374"⟩, ⟨83, "DU/2020/568"⟩, ⟨86, "DU/2021/2133"⟩, ⟨89, "DU/2022/655"⟩, ⟨92, "DU/2022/583"⟩, ⟨98, "DU/2022/2463"⟩, ⟨99, "DU/2023/1641"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨48, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1089

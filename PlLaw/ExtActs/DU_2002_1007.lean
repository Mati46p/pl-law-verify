import PlLaw.Ext

/-! DU/2002/1007: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1007
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2014/295" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/32" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2021/255"⟩, ⟨16, "DU/2014/295"⟩, ⟨20, "DU/2022/655"⟩, ⟨21, "DU/1990/179"⟩, ⟨22, "DU/2002/676"⟩, ⟨23, "DU/2006/709"⟩, ⟨24, "DU/2006/708"⟩, ⟨25, "DU/2018/138"⟩, ⟨26, "DU/1990/462"⟩, ⟨27, "DU/2016/1947"⟩, ⟨28, "DU/2010/523"⟩, ⟨29, "DU/1991/400"⟩, ⟨30, "DU/1999/1063"⟩, ⟨31, "DU/2017/32"⟩, ⟨33, "DU/2016/542"⟩, ⟨35, "DU/2016/542"⟩, ⟨36, "DU/2016/542"⟩, ⟨83, "DU/2018/1668"⟩, ⟨95, "DU/2016/542"⟩, ⟨96, "DU/2018/649"⟩, ⟨104, "DU/2018/646"⟩, ⟨105, "DU/2018/649"⟩, ⟨131, "DU/2011/1367"⟩, ⟨158, "DU/2019/1214"⟩, ⟨160, "DU/2019/1214"⟩, ⟨161, "DU/2011/981"⟩, ⟨170, "DU/2019/1214"⟩, ⟨176, "DU/2011/981"⟩, ⟨198, "DU/1994/535"⟩, ⟨265, "DU/1960/168"⟩, ⟨288, "DU/2019/1214"⟩, ⟨294, "DU/2011/981"⟩, ⟨299, "DU/2011/981"⟩, ⟨303, "DU/1994/535"⟩, ⟨325, "DU/2011/981"⟩, ⟨343, "DU/2002/1112"⟩, ⟨346, "DU/2001/1545"⟩, ⟨346, "DU/2011/1368"⟩, ⟨346, "DU/2001/43"⟩, ⟨346, "DU/2011/1367"⟩, ⟨392, "DU/1960/168"⟩, ⟨417, "DU/2019/1214"⟩, ⟨550, "DU/2019/1214"⟩, ⟨551, "DU/2011/981"⟩, ⟨629, "DU/2016/542"⟩, ⟨708, "DU/2016/542"⟩, ⟨803, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1007

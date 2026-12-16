import PlLaw.Ext

/-! DU/2006/1635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1757" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | "DU/2025/921" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1997/741"⟩, ⟨18, "DU/2000/1118"⟩, ⟨21, "DU/2005/1418"⟩, ⟨22, "DU/2006/1043"⟩, ⟨31, "DU/2017/1529"⟩, ⟨32, "DU/2001/627"⟩, ⟨89, "DU/2014/1741"⟩, ⟨95, "DU/2006/1635"⟩, ⟨101, "DU/1964/93"⟩, ⟨106, "DU/1994/414"⟩, ⟨109, "DU/1994/414"⟩, ⟨113, "DU/1994/414"⟩, ⟨122, "DU/1994/414"⟩, ⟨130, "DU/2012/161"⟩, ⟨144, "DU/2015/1844"⟩, ⟨170, "DU/2018/646"⟩, ⟨224, "DU/1960/168"⟩, ⟨226, "DU/1997/348"⟩, ⟨261, "DU/2009/11"⟩, ⟨262, "DU/2022/1812"⟩, ⟨263, "DU/2022/2236"⟩, ⟨263, "DU/2013/1650"⟩, ⟨263, "DU/1964/59"⟩, ⟨264, "DU/2013/1650"⟩, ⟨267, "DU/2013/1650"⟩, ⟨268, "DU/2013/1650"⟩, ⟨269, "DU/2013/1650"⟩, ⟨273, "DU/2013/1650"⟩, ⟨317, "DU/2018/1668"⟩, ⟨320, "DU/2021/1718"⟩, ⟨320, "DU/2007/859"⟩, ⟨320, "DU/2011/981"⟩, ⟨330, "DU/2018/1668"⟩, ⟨338, "DU/2004/625"⟩, ⟨339, "DU/2009/11"⟩, ⟨339, "DU/2010/1131"⟩, ⟨339, "DU/2025/921"⟩, ⟨339, "DU/2024/1757"⟩, ⟨339, "DU/2004/535"⟩, ⟨339, "DU/2024/1222"⟩, ⟨339, "DU/2022/655"⟩, ⟨339, "DU/2025/619"⟩, ⟨342, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨94, "DU/2000/960"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1635

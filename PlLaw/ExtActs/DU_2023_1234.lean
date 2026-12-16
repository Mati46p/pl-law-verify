import PlLaw.Ext

/-! DU/2023/1234: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1234
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2025/1019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2005/565"⟩, ⟨23, "DU/2005/565"⟩, ⟨25, "DU/2005/565"⟩, ⟨40, "DU/2005/565"⟩, ⟨41, "DU/2005/565"⟩, ⟨47, "DU/2005/565"⟩, ⟨58, "DU/2005/565"⟩, ⟨67, "DU/1991/425"⟩, ⟨68, "DU/2018/1668"⟩, ⟨182, "DU/2005/565"⟩, ⟨204, "DU/2005/565"⟩, ⟨232, "DU/1997/602"⟩, ⟨270, "DU/2017/59"⟩, ⟨274, "DU/1991/425"⟩, ⟨330, "DU/2018/1560"⟩, ⟨333, "DU/2018/723"⟩, ⟨341, "DU/2024/1717"⟩, ⟨342, "DU/2025/1019"⟩, ⟨359, "DU/1982/19"⟩, ⟨360, "DU/2022/583"⟩, ⟨363, "DU/2011/814"⟩, ⟨364, "DU/2011/151"⟩, ⟨365, "DU/2005/565"⟩, ⟨366, "DU/1997/602"⟩, ⟨369, "DU/2010/1131"⟩, ⟨370, "DU/1997/152"⟩, ⟨371, "DU/2009/1708"⟩, ⟨372, "DU/2011/1039"⟩, ⟨373, "DU/2015/1994"⟩, ⟨374, "DU/2021/97"⟩, ⟨375, "DU/2022/2280"⟩, ⟨376, "DU/2022/2705"⟩, ⟨377, "DU/1997/776"⟩, ⟨378, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1234

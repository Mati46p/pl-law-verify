import PlLaw.Ext

/-! DU/2023/2029: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_2029
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/449" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1238" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1133" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/981"⟩, ⟨361, "DU/1991/131"⟩, ⟨365, "DU/1994/414"⟩, ⟨366, "DU/1997/348"⟩, ⟨373, "DU/1997/602"⟩, ⟨374, "DU/1997/741"⟩, ⟨377, "DU/1997/943"⟩, ⟨378, "DU/2001/43"⟩, ⟨379, "DU/2001/627"⟩, ⟨385, "DU/2003/449"⟩, ⟨388, "DU/2003/717"⟩, ⟨402, "DU/2003/789"⟩, ⟨403, "DU/2003/721"⟩, ⟨404, "DU/2008/1227"⟩, ⟨414, "DU/2009/340"⟩, ⟨415, "DU/2009/700"⟩, ⟨419, "DU/2010/963"⟩, ⟨420, "DU/2013/21"⟩, ⟨421, "DU/2013/1238"⟩, ⟨422, "DU/2014/1133"⟩, ⟨426, "DU/2015/1223"⟩, ⟨447, "DU/2015/1265"⟩, ⟨451, "DU/2017/1566"⟩, ⟨475, "DU/2018/646"⟩, ⟨477, "DU/2019/630"⟩, ⟨481, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨476, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_2029

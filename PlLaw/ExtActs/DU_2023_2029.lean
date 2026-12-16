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
  | "DU/2001/1148" => .obowiazujacy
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
  | "DU/2021/234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/981"⟩, ⟨114, "DU/2017/1566"⟩, ⟨324, "DU/2015/1223"⟩, ⟨400, "DU/2001/1148"⟩, ⟨403, "DU/1991/131"⟩, ⟨406, "DU/2021/234"⟩, ⟨407, "DU/1994/414"⟩, ⟨408, "DU/1997/348"⟩, ⟨415, "DU/1997/602"⟩, ⟨416, "DU/1997/741"⟩, ⟨418, "DU/2011/981"⟩, ⟨419, "DU/1997/943"⟩, ⟨420, "DU/2001/43"⟩, ⟨421, "DU/2001/627"⟩, ⟨427, "DU/2003/449"⟩, ⟨430, "DU/2003/717"⟩, ⟨434, "DU/2011/981"⟩, ⟨438, "DU/2011/981"⟩, ⟨444, "DU/2003/789"⟩, ⟨445, "DU/2003/721"⟩, ⟨446, "DU/2008/1227"⟩, ⟨456, "DU/2009/340"⟩, ⟨457, "DU/2009/700"⟩, ⟨460, "DU/2011/981"⟩, ⟨461, "DU/2010/963"⟩, ⟨462, "DU/2013/21"⟩, ⟨463, "DU/2013/1238"⟩, ⟨464, "DU/2014/1133"⟩, ⟨468, "DU/2015/1223"⟩, ⟨489, "DU/2015/1265"⟩, ⟨493, "DU/2017/1566"⟩, ⟨521, "DU/2018/646"⟩, ⟨523, "DU/2019/630"⟩, ⟨526, "DU/2011/981"⟩, ⟨527, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨522, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_2029

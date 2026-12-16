import PlLaw.Ext

/-! DU/2007/1033: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1033
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/991" => .uchylony
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/876" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/2103" => .uchylony
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1854" => .uchylony
  | "DU/2023/1075" => .obowiazujacy
  | "DU/2023/1414" => .obowiazujacy
  | "DU/2023/1436" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/569" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/885" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1597"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/1033"⟩, ⟨1, "DU/2023/1597"⟩, ⟨30, "DU/2023/1597"⟩, ⟨30, "DU/2023/1681"⟩, ⟨30, "DU/2023/1762"⟩, ⟨30, "DU/2015/478"⟩, ⟨32, "DU/2023/1597"⟩, ⟨38, "DU/2015/478"⟩, ⟨229, "DU/2016/542"⟩, ⟨378, "DU/2016/542"⟩, ⟨389, "DU/2023/641"⟩, ⟨389, "DU/2023/803"⟩, ⟨389, "DU/2023/1414"⟩, ⟨389, "DU/2023/2029"⟩, ⟨389, "DU/2018/646"⟩, ⟨390, "DU/2004/76"⟩, ⟨407, "DU/2023/1075"⟩, ⟨407, "DU/2004/625"⟩, ⟨507, "DU/2005/1399"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/569"⟩, ⟨30, "DU/2023/1436"⟩, ⟨229, "DU/2022/1854"⟩, ⟨389, "DU/2023/221"⟩, ⟨390, "DU/2023/885"⟩, ⟨507, "DU/2000/991"⟩, ⟨507, "DU/2004/876"⟩, ⟨507, "DU/2005/2103"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1033

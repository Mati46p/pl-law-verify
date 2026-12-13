import PlLaw.Ext

/-! DU/2024/1881: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1881
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1112" => .uchylony
  | "DU/2024/1145" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1286" => .uchylony
  | "DU/2024/1289" => .uchylony
  | "DU/2024/1361" => .uchylony
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1847" => .obowiazujacy
  | "DU/2024/1853" => .obowiazujacy
  | "DU/2024/266" => .uchylony
  | "DU/2024/54" => .uchylony
  | "DU/2024/725" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/910" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/834"⟩, ⟨0, "DU/2024/859"⟩, ⟨0, "DU/2024/1847"⟩, ⟨0, "DU/1997/348"⟩, ⟨144, "DU/2024/834"⟩, ⟨144, "DU/2024/1222"⟩, ⟨144, "DU/2024/1847"⟩, ⟨144, "DU/1994/414"⟩, ⟨151, "DU/2024/1222"⟩, ⟨151, "DU/2024/1717"⟩, ⟨151, "DU/1997/741"⟩, ⟨152, "DU/2000/1099"⟩, ⟨162, "DU/2024/834"⟩, ⟨162, "DU/2024/1089"⟩, ⟨162, "DU/2024/1222"⟩, ⟨162, "DU/2024/1847"⟩, ⟨162, "DU/2024/1853"⟩, ⟨162, "DU/2001/627"⟩, ⟨163, "DU/2008/1227"⟩, ⟨166, "DU/2009/700"⟩, ⟨175, "DU/2024/1847"⟩, ⟨175, "DU/2015/478"⟩, ⟨194, "DU/2024/1853"⟩, ⟨194, "DU/2018/317"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/266"⟩, ⟨144, "DU/2024/725"⟩, ⟨151, "DU/2024/1145"⟩, ⟨152, "DU/2024/910"⟩, ⟨162, "DU/2024/54"⟩, ⟨163, "DU/2024/1112"⟩, ⟨166, "DU/2024/1286"⟩, ⟨175, "DU/2024/1361"⟩, ⟨194, "DU/2024/1289"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1881

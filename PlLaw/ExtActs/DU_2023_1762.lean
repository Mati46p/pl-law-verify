import PlLaw.Ext

/-! DU/2023/1762: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1762
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/2376" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/478"⟩, ⟨113, "DU/2018/2073"⟩, ⟨417, "DU/1989/163"⟩, ⟨418, "DU/1994/414"⟩, ⟨421, "DU/1997/348"⟩, ⟨447, "DU/2015/478"⟩, ⟨465, "DU/1997/741"⟩, ⟨465, "DU/2015/478"⟩, ⟨466, "DU/2001/627"⟩, ⟨467, "DU/2004/2507"⟩, ⟨468, "DU/2014/1200"⟩, ⟨469, "DU/2018/2073"⟩, ⟨472, "DU/2021/234"⟩, ⟨478, "DU/2021/1093"⟩, ⟨479, "DU/2021/2376"⟩, ⟨552, "DU/1982/210"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1762

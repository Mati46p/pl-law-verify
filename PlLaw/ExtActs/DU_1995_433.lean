import PlLaw.Ext

/-! DU/1995/433: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_433
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1976/121" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1994/388"⟩, ⟨14, "DU/2015/1322"⟩, ⟨28, "DU/1994/591"⟩, ⟨33, "DU/1997/741"⟩, ⟨34, "DU/1997/741"⟩, ⟨141, "DU/1964/93"⟩, ⟨142, "DU/1964/93"⟩, ⟨147, "DU/1964/93"⟩, ⟨166, "DU/2015/1322"⟩, ⟨170, "DU/1966/151"⟩, ⟨214, "DU/1966/151"⟩, ⟨215, "DU/1966/151"⟩, ⟨219, "DU/1997/776"⟩, ⟨261, "DU/2022/655"⟩, ⟨262, "DU/2022/655"⟩, ⟨288, "DU/2011/1203"⟩, ⟨290, "DU/2011/1203"⟩, ⟨326, "DU/2011/1203"⟩, ⟨343, "DU/2011/1203"⟩, ⟨345, "DU/2011/1203"⟩, ⟨427, "DU/2015/1322"⟩, ⟨432, "DU/2015/1322"⟩, ⟨433, "DU/1964/93"⟩, ⟨436, "DU/2001/733"⟩, ⟨441, "DU/1990/179"⟩, ⟨442, "DU/1990/462"⟩, ⟨443, "DU/1991/400"⟩, ⟨444, "DU/2018/138"⟩, ⟨478, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨73, "DU/1976/121"⟩, ⟨491, "DU/1976/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_433

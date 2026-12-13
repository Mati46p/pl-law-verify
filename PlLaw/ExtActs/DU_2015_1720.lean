import PlLaw.Ext

/-! DU/2015/1720: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1720
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2004/1983" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2011/1054" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1409" => .uchylony
  | "DU/2015/782" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/1994/414"⟩, ⟨43, "DU/1994/414"⟩, ⟨47, "DU/2012/1529"⟩, ⟨84, "DU/2004/1983"⟩, ⟨84, "DU/2006/1355"⟩, ⟨84, "DU/2009/1008"⟩, ⟨101, "DU/2004/535"⟩, ⟨102, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/2013/1409"⟩, ⟨101, "DU/2011/1054"⟩, ⟨102, "DU/2015/782"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1720

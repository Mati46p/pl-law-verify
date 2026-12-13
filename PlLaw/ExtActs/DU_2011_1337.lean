import PlLaw.Ext

/-! DU/2011/1337: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1337
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/444" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2009/1220" => .uchylony
  | "DU/2010/651" => .uchylony
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/170" => .obowiazujacy
  | "DU/2011/59" => .uchylony
  | "DU/2011/622" => .obowiazujacy
  | "DU/2011/897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/880"⟩, ⟨30, "DU/2011/170"⟩, ⟨30, "DU/2011/622"⟩, ⟨30, "DU/1991/444"⟩, ⟨31, "DU/1997/741"⟩, ⟨32, "DU/2011/897"⟩, ⟨32, "DU/2011/1016"⟩, ⟨61, "DU/2001/627"⟩, ⟨75, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/1220"⟩, ⟨30, "DU/2011/59"⟩, ⟨31, "DU/2010/651"⟩, ⟨61, "DU/2008/150"⟩, ⟨75, "DU/2010/651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1337

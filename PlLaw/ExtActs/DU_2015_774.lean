import PlLaw.Ext

/-! DU/2015/774: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_774
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨1, "DU/1971/114"⟩, ⟨5, "DU/1985/60"⟩, ⟨6, "DU/1985/60"⟩, ⟨17, "DU/2004/880"⟩, ⟨21, "DU/1991/31"⟩, ⟨23, "DU/2003/717"⟩, ⟨28, "DU/1994/414"⟩, ⟨31, "DU/2008/1227"⟩, ⟨34, "DU/2001/627"⟩, ⟨35, "DU/2003/717"⟩, ⟨59, "DU/2003/1568"⟩, ⟨64, "DU/2003/717"⟩, ⟨66, "DU/2004/880"⟩, ⟨68, "DU/2003/717"⟩, ⟨77, "DU/1960/168"⟩, ⟨99, "DU/1960/168"⟩, ⟨112, "DU/1960/168"⟩, ⟨117, "DU/2008/1227"⟩, ⟨139, "DU/1966/151"⟩, ⟨139, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_774

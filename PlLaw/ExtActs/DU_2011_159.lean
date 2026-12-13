import PlLaw.Ext

/-! DU/2011/159: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_159
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1502" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2005/1087" => .obowiazujacy
  | "DU/2005/2019" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2010/1623" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨146, "DU/1991/131"⟩, ⟨147, "DU/1994/414"⟩, ⟨150, "DU/2001/627"⟩, ⟨153, "DU/2003/717"⟩, ⟨160, "DU/2005/1087"⟩, ⟨161, "DU/2008/1227"⟩, ⟨210, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/2019"⟩, ⟨0, "DU/2001/1229"⟩, ⟨146, "DU/2003/1502"⟩, ⟨147, "DU/2010/1623"⟩, ⟨150, "DU/2008/150"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_159

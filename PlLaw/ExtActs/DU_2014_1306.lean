import PlLaw.Ext

/-! DU/2014/1306: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1306
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/769" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2012/1112" => .uchylony
  | "DU/2013/1203" => .uchylony
  | "DU/2014/1025" => .uchylony
  | "DU/2014/1161" => .obowiazujacy
  | "DU/2014/1296" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/535"⟩, ⟨5, "DU/2014/1161"⟩, ⟨5, "DU/1997/769"⟩, ⟨8, "DU/2014/1296"⟩, ⟨8, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1112"⟩, ⟨5, "DU/2013/1203"⟩, ⟨8, "DU/2014/1025"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1306

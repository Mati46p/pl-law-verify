import PlLaw.Ext

/-! DU/2015/122: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_122
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/1337" => .obowiazujacy
  | "DU/2011/897" => .obowiazujacy
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1399" => .uchylony
  | "DU/2013/1593" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/87" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/21"⟩, ⟨33, "DU/2013/1593"⟩, ⟨33, "DU/2015/87"⟩, ⟨33, "DU/1996/622"⟩, ⟨34, "DU/2001/627"⟩, ⟨38, "DU/2011/897"⟩, ⟨38, "DU/2011/1016"⟩, ⟨38, "DU/2011/1337"⟩, ⟨39, "DU/2011/897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨33, "DU/2013/1399"⟩, ⟨34, "DU/2013/1232"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_122

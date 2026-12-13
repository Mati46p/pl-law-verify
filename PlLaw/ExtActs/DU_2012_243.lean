import PlLaw.Ext

/-! DU/2012/243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2007/1702" => .uchylony
  | "DU/2007/217" => .uchylony
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/1051" => .uchylony
  | "DU/2008/634" => .obowiazujacy
  | "DU/2010/197" => .obowiazujacy
  | "DU/2011/868" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨93, "DU/2003/2221"⟩, ⟨97, "DU/2004/386"⟩, ⟨103, "DU/2007/427"⟩, ⟨106, "DU/2008/634"⟩, ⟨109, "DU/2010/197"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/1051"⟩, ⟨0, "DU/2007/217"⟩, ⟨93, "DU/2011/868"⟩, ⟨97, "DU/2007/1702"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_243

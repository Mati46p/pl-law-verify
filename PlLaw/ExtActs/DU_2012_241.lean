import PlLaw.Ext

/-! DU/2012/241: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_241
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/318" => .obowiazujacy
  | "DU/1984/320" => .obowiazujacy
  | "DU/2005/1016" => .obowiazujacy
  | "DU/2008/1173" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1984/318"⟩, ⟨4, "DU/1984/319"⟩, ⟨4, "DU/1986/177"⟩, ⟨4, "DU/2005/1016"⟩, ⟨4, "DU/1984/320"⟩, ⟨4, "DU/1984/321"⟩, ⟨4, "DU/2008/1173"⟩, ⟨6, "DU/2011/1368"⟩, ⟨17, "DU/2011/1368"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_241

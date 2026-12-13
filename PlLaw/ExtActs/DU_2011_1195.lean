import PlLaw.Ext

/-! DU/2011/1195: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1195
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/85" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2006/993" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/1447" => .uchylony
  | "DU/2010/1593" => .obowiazujacy
  | "DU/2011/768" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1198"⟩, ⟨16, "DU/1995/439"⟩, ⟨19, "DU/1997/602"⟩, ⟨28, "DU/2005/565"⟩, ⟨29, "DU/2010/1427"⟩, ⟨29, "DU/2010/1593"⟩, ⟨29, "DU/2011/768"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2006/993"⟩, ⟨13, "DU/1974/85"⟩, ⟨19, "DU/2005/908"⟩, ⟨20, "DU/2005/2019"⟩, ⟨20, "DU/2001/1229"⟩, ⟨24, "DU/2010/1447"⟩, ⟨24, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1195

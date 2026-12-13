import PlLaw.Ext

/-! DU/2006/319: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_319
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/2001/953" => .uchylony
  | "DU/2003/1548" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2005/1420" => .uchylony
  | "DU/2005/2104" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1982/214"⟩, ⟨9, "DU/1996/492"⟩, ⟨12, "DU/1997/943"⟩, ⟨18, "DU/2003/717"⟩, ⟨28, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2001/953"⟩, ⟨9, "DU/2003/199"⟩, ⟨12, "DU/2003/1548"⟩, ⟨15, "DU/1999/483"⟩, ⟨21, "DU/2005/2104"⟩, ⟨21, "DU/2005/1420"⟩, ⟨28, "DU/1998/94"⟩, ⟨32, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_319

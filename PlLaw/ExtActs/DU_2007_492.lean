import PlLaw.Ext

/-! DU/2007/492: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_492
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1379" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2002/1263" => .uchylony
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/533" => .uchylony
  | "DU/2004/896" => .uchylony
  | "DU/2006/1217" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1381"⟩, ⟨223, "DU/2001/1382"⟩, ⟨230, "DU/2002/1661"⟩, ⟨231, "DU/2004/287"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/533"⟩, ⟨222, "DU/2001/1379"⟩, ⟨222, "DU/2002/1263"⟩, ⟨222, "DU/2004/896"⟩, ⟨222, "DU/2006/1217"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_492

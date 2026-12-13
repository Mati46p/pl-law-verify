import PlLaw.Ext

/-! DU/2004/1202: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1202
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/2001/1593" => .uchylony
  | "DU/2002/1806" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/2199" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/1080"⟩, ⟨1, "DU/1981/101"⟩, ⟨2, "DU/1996/350"⟩, ⟨10, "DU/2002/1806"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2003/2199"⟩, ⟨10, "DU/2001/1593"⟩, ⟨10, "DU/2002/984"⟩, ⟨10, "DU/1990/124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1202

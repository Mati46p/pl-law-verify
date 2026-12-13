import PlLaw.Ext

/-! DU/2003/1865: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1865
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1196" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/982" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1652" => .obowiazujacy
  | "DU/2003/78" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨184, "DU/2002/1271"⟩, ⟨184, "DU/2003/1652"⟩, ⟨184, "DU/1991/335"⟩, ⟨185, "DU/2001/1085"⟩, ⟨185, "DU/2002/1196"⟩, ⟨185, "DU/2003/78"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨184, "DU/2002/982"⟩, ⟨184, "DU/2002/984"⟩, ⟨186, "DU/2001/1229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1865

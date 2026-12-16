import PlLaw.Ext

/-! DU/2003/1935: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1935
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/553" => .obowiazujacy
  | "DU/1999/729" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2003/1061" => .obowiazujacy
  | "DU/2003/1142" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/553"⟩, ⟨0, "DU/1997/840"⟩, ⟨0, "DU/1999/729"⟩, ⟨0, "DU/1999/931"⟩, ⟨0, "DU/2000/548"⟩, ⟨0, "DU/2000/1027"⟩, ⟨0, "DU/2001/1071"⟩, ⟨0, "DU/2003/1061"⟩, ⟨0, "DU/2003/1142"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/1216"⟩, ⟨0, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1935

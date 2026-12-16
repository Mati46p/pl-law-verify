import PlLaw.Ext

/-! DU/2003/1569: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1569
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/603" => .uchylony
  | "DU/2000/717" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1803" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2003/1302" => .uchylony
  | "DU/2003/774" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/930"⟩, ⟨0, "DU/2000/717"⟩, ⟨0, "DU/2001/82"⟩, ⟨0, "DU/2001/1149"⟩, ⟨0, "DU/2002/365"⟩, ⟨0, "DU/2002/676"⟩, ⟨0, "DU/2002/804"⟩, ⟨0, "DU/2002/1178"⟩, ⟨0, "DU/2002/1803"⟩, ⟨0, "DU/2003/774"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/603"⟩, ⟨0, "DU/2003/1302"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1569

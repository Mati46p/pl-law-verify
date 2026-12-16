import PlLaw.Ext

/-! DU/2005/725: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_725
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2001/1788" => .obowiazujacy
  | "DU/2001/622" => .uchylony
  | "DU/2001/968" => .obowiazujacy
  | "DU/2004/1264" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/968"⟩, ⟨0, "DU/2001/1788"⟩, ⟨0, "DU/2004/1264"⟩, ⟨0, "DU/1996/395"⟩, ⟨0, "DU/1994/537"⟩, ⟨2, "DU/1994/537"⟩, ⟨10, "DU/1994/537"⟩, ⟨23, "DU/1998/1118"⟩, ⟨24, "DU/1991/350"⟩, ⟨25, "DU/2001/968"⟩, ⟨25, "DU/2001/1788"⟩, ⟨25, "DU/2004/1264"⟩, ⟨25, "DU/1994/537"⟩, ⟨26, "DU/1996/395"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/622"⟩, ⟨23, "DU/2004/353"⟩, ⟨24, "DU/2000/176"⟩, ⟨25, "DU/2001/622"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_725

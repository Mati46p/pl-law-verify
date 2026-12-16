import PlLaw.Ext

/-! DU/2004/2779: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2779
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2001/1786" => .uchylony
  | "DU/2001/974" => .uchylony
  | "DU/2002/1515" => .obowiazujacy
  | "DU/2002/371" => .uchylony
  | "DU/2002/87" => .uchylony
  | "DU/2003/2263" => .uchylony
  | "DU/2003/658" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2004/444" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1515"⟩, ⟨0, "DU/2003/658"⟩, ⟨0, "DU/2004/444"⟩, ⟨0, "DU/1991/75"⟩, ⟨25, "DU/1998/1118"⟩, ⟨26, "DU/1974/117"⟩, ⟨29, "DU/2002/1515"⟩, ⟨29, "DU/2003/658"⟩, ⟨29, "DU/2004/444"⟩, ⟨29, "DU/1991/75"⟩, ⟨34, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/371"⟩, ⟨25, "DU/2004/353"⟩, ⟨26, "DU/2002/87"⟩, ⟨29, "DU/2002/371"⟩, ⟨34, "DU/2000/176"⟩, ⟨40, "DU/2001/974"⟩, ⟨40, "DU/2001/1786"⟩, ⟨40, "DU/2003/2263"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2779

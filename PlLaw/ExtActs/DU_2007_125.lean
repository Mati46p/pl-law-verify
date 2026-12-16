import PlLaw.Ext

/-! DU/2007/125: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_125
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/254" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1985/91" => .obowiazujacy
  | "DU/1986/180" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/258" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2004/291" => .uchylony
  | "DU/2004/574" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨26, "DU/1985/91"⟩, ⟨36, "DU/1989/163"⟩, ⟨41, "DU/1991/131"⟩, ⟨55, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨22, "DU/1956/254"⟩, ⟨23, "DU/1974/85"⟩, ⟨29, "DU/1986/180"⟩, ⟨44, "DU/1991/258"⟩, ⟨47, "DU/1994/96"⟩, ⟨61, "DU/2001/1229"⟩, ⟨64, "DU/2004/291"⟩, ⟨67, "DU/2004/574"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_125

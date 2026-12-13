import PlLaw.Ext

/-! DU/2000/1104: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1104
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/329" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/736" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/651" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/96" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/703"⟩, ⟨0, "DU/2000/816"⟩, ⟨0, "DU/1991/350"⟩, ⟨35, "DU/1992/86"⟩, ⟨163, "DU/1996/496"⟩, ⟨163, "DU/1997/943"⟩, ⟨163, "DU/1998/759"⟩, ⟨163, "DU/1998/1126"⟩, ⟨163, "DU/2000/136"⟩, ⟨163, "DU/2000/239"⟩, ⟨163, "DU/1991/425"⟩, ⟨167, "DU/1999/96"⟩, ⟨167, "DU/2000/136"⟩, ⟨170, "DU/1998/930"⟩, ⟨206, "DU/1998/887"⟩, ⟨206, "DU/1998/1118"⟩, ⟨206, "DU/1999/228"⟩, ⟨206, "DU/1999/636"⟩, ⟨206, "DU/1999/875"⟩, ⟨206, "DU/1999/1256"⟩, ⟨206, "DU/2000/118"⟩, ⟨206, "DU/2000/1041"⟩, ⟨207, "DU/1998/668"⟩, ⟨207, "DU/1998/1118"⟩, ⟨207, "DU/1999/636"⟩, ⟨207, "DU/1999/1256"⟩, ⟨237, "DU/1997/736"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/176"⟩, ⟨0, "DU/2000/270"⟩, ⟨163, "DU/1996/329"⟩, ⟨163, "DU/1997/153"⟩, ⟨163, "DU/2000/550"⟩, ⟨206, "DU/1999/802"⟩, ⟨207, "DU/1998/651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1104

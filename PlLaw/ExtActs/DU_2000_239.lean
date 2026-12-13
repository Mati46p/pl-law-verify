import PlLaw.Ext

/-! DU/2000/239: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_239
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1996/329" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/357" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1152" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/1982/19"⟩, ⟨119, "DU/1998/668"⟩, ⟨119, "DU/1998/717"⟩, ⟨119, "DU/1999/1152"⟩, ⟨119, "DU/1974/141"⟩, ⟨120, "DU/1996/496"⟩, ⟨120, "DU/1997/943"⟩, ⟨120, "DU/1998/759"⟩, ⟨120, "DU/1998/1126"⟩, ⟨120, "DU/2000/136"⟩, ⟨120, "DU/1991/425"⟩, ⟨124, "DU/1998/872"⟩, ⟨124, "DU/1998/1126"⟩, ⟨124, "DU/2000/70"⟩, ⟨124, "DU/2000/136"⟩, ⟨125, "DU/1999/1255"⟩, ⟨161, "DU/1999/1255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/357"⟩, ⟨119, "DU/1998/94"⟩, ⟨120, "DU/1996/329"⟩, ⟨120, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_239

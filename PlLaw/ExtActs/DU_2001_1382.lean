import PlLaw.Ext

/-! DU/2001/1382: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1382
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1993/249" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1380" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1985/49"⟩, ⟨10, "DU/1991/27"⟩, ⟨11, "DU/1991/179"⟩, ⟨20, "DU/1997/152"⟩, ⟨27, "DU/1997/681"⟩, ⟨30, "DU/1997/943"⟩, ⟨75, "DU/1974/141"⟩, ⟨84, "DU/1974/141"⟩, ⟨99, "DU/2001/1381"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/1991/452"⟩, ⟨14, "DU/1991/408"⟩, ⟨17, "DU/1993/249"⟩, ⟨21, "DU/1997/153"⟩, ⟨59, "DU/1991/408"⟩, ⟨86, "DU/1991/452"⟩, ⟨100, "DU/2001/1380"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1382

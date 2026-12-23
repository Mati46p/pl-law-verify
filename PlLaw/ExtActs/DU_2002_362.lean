import PlLaw.Ext

/-! DU/2002/362: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_362
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1996/329" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1615" => .obowiazujacy
  | "DU/2001/1794" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/759"⟩, ⟨0, "DU/1998/1126"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/239"⟩, ⟨0, "DU/2000/1104"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2000/1320"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/2001/1615"⟩, ⟨0, "DU/1991/425"⟩, ⟨12, "DU/2000/239"⟩, ⟨12, "DU/2001/1194"⟩, ⟨12, "DU/2001/1794"⟩, ⟨15, "DU/2001/1194"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/329"⟩, ⟨0, "DU/1997/153"⟩, ⟨0, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_362

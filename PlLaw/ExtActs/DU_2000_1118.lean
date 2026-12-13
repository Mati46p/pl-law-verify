import PlLaw.Ext

/-! DU/2000/1118: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1118
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/49" => .uchylony
  | "DU/1984/34" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1996/329" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/128" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/692" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/431" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/684" => .uchylony
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/929" => .uchylony
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/353" => .uchylony
  | "DU/2000/384" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/820" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1998/757"⟩, ⟨5, "DU/1999/532"⟩, ⟨8, "DU/1960/168"⟩, ⟨50, "DU/1960/168"⟩, ⟨59, "DU/1998/668"⟩, ⟨59, "DU/1998/1126"⟩, ⟨85, "DU/1996/496"⟩, ⟨85, "DU/1997/943"⟩, ⟨85, "DU/1998/759"⟩, ⟨85, "DU/1998/1126"⟩, ⟨85, "DU/2000/136"⟩, ⟨85, "DU/2000/239"⟩, ⟨85, "DU/2000/1104"⟩, ⟨85, "DU/1991/425"⟩, ⟨94, "DU/1960/168"⟩, ⟨181, "DU/1997/255"⟩, ⟨181, "DU/1997/403"⟩, ⟨181, "DU/1997/569"⟩, ⟨181, "DU/1997/692"⟩, ⟨181, "DU/1997/770"⟩, ⟨181, "DU/1997/776"⟩, ⟨181, "DU/1998/431"⟩, ⟨181, "DU/1998/668"⟩, ⟨181, "DU/1998/887"⟩, ⟨181, "DU/1998/1118"⟩, ⟨181, "DU/1999/636"⟩, ⟨181, "DU/2000/136"⟩, ⟨182, "DU/1998/668"⟩, ⟨182, "DU/1998/1126"⟩, ⟨204, "DU/1996/492"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1984/34"⟩, ⟨5, "DU/1997/739"⟩, ⟨59, "DU/1997/739"⟩, ⟨85, "DU/1996/329"⟩, ⟨85, "DU/1997/153"⟩, ⟨85, "DU/2000/550"⟩, ⟨181, "DU/1997/128"⟩, ⟨181, "DU/1997/153"⟩, ⟨181, "DU/1998/684"⟩, ⟨181, "DU/1998/1112"⟩, ⟨181, "DU/2000/384"⟩, ⟨181, "DU/2000/550"⟩, ⟨181, "DU/2000/820"⟩, ⟨181, "DU/1995/1"⟩, ⟨182, "DU/1997/739"⟩, ⟨190, "DU/2000/353"⟩, ⟨190, "DU/1962/49"⟩, ⟨204, "DU/1999/929"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1118

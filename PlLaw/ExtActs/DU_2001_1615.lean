import PlLaw.Ext

/-! DU/2001/1615: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1615
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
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
  | "DU/1999/96" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1312" => .obowiazujacy
  | "DU/2000/1323" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/291" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1404" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/239"⟩, ⟨0, "DU/2000/291"⟩, ⟨0, "DU/2000/1323"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/1982/19"⟩, ⟨1, "DU/1996/496"⟩, ⟨1, "DU/1997/943"⟩, ⟨1, "DU/1998/759"⟩, ⟨1, "DU/1998/1126"⟩, ⟨1, "DU/2000/136"⟩, ⟨1, "DU/2000/239"⟩, ⟨1, "DU/2000/1104"⟩, ⟨1, "DU/2000/1268"⟩, ⟨1, "DU/2000/1320"⟩, ⟨1, "DU/2001/1194"⟩, ⟨1, "DU/1991/425"⟩, ⟨18, "DU/1999/96"⟩, ⟨18, "DU/2000/136"⟩, ⟨18, "DU/2000/1104"⟩, ⟨18, "DU/2000/1312"⟩, ⟨18, "DU/2001/1194"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/357"⟩, ⟨0, "DU/2001/1404"⟩, ⟨1, "DU/1996/329"⟩, ⟨1, "DU/1997/153"⟩, ⟨1, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1615

import PlLaw.Ext

/-! DU/2001/640: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_640
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/1026" => .uchylony
  | "DU/1997/1084" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/407" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/402" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1316" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/92" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1997/939"⟩, ⟨4, "DU/1998/1118"⟩, ⟨4, "DU/1999/399"⟩, ⟨4, "DU/2000/1027"⟩, ⟨4, "DU/2000/1037"⟩, ⟨4, "DU/2000/1252"⟩, ⟨4, "DU/2000/1316"⟩, ⟨4, "DU/2001/64"⟩, ⟨6, "DU/1999/931"⟩, ⟨6, "DU/2000/1099"⟩, ⟨23, "DU/1997/770"⟩, ⟨23, "DU/1998/668"⟩, ⟨23, "DU/2000/269"⟩, ⟨23, "DU/2000/1250"⟩, ⟨23, "DU/2000/1268"⟩, ⟨23, "DU/2001/320"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1998/1063"⟩, ⟨4, "DU/1999/95"⟩, ⟨4, "DU/2000/1191"⟩, ⟨4, "DU/2000/1216"⟩, ⟨6, "DU/1998/1063"⟩, ⟨23, "DU/1997/117"⟩, ⟨23, "DU/1997/407"⟩, ⟨23, "DU/1997/1026"⟩, ⟨23, "DU/1997/1084"⟩, ⟨23, "DU/1998/1063"⟩, ⟨23, "DU/1999/402"⟩, ⟨23, "DU/1999/802"⟩, ⟨23, "DU/2001/92"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_640

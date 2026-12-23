import PlLaw.Ext

/-! DU/2001/1195: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1195
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1316" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/939"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/1999/399"⟩, ⟨0, "DU/2000/1027"⟩, ⟨0, "DU/2000/1037"⟩, ⟨0, "DU/2000/1252"⟩, ⟨0, "DU/2000/1316"⟩, ⟨0, "DU/2001/64"⟩, ⟨0, "DU/2001/1084"⟩, ⟨93, "DU/1994/591"⟩, ⟨93, "DU/1997/183"⟩, ⟨93, "DU/1997/272"⟩, ⟨93, "DU/1997/554"⟩, ⟨93, "DU/1997/939"⟩, ⟨93, "DU/1998/382"⟩, ⟨93, "DU/1998/668"⟩, ⟨93, "DU/1998/669"⟩, ⟨93, "DU/1999/75"⟩, ⟨93, "DU/1999/931"⟩, ⟨93, "DU/2000/703"⟩, ⟨93, "DU/2000/1037"⟩, ⟨93, "DU/2000/1186"⟩, ⟨93, "DU/2001/1117"⟩, ⟨94, "DU/2000/1252"⟩, ⟨104, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/1063"⟩, ⟨0, "DU/1999/95"⟩, ⟨0, "DU/2000/1191"⟩, ⟨0, "DU/2000/1216"⟩, ⟨93, "DU/1997/754"⟩, ⟨93, "DU/1997/933"⟩, ⟨93, "DU/1997/945"⟩, ⟨93, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1195

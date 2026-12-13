import PlLaw.Ext

/-! DU/2000/1310: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1310
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/511" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/693" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/32"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/508"⟩, ⟨0, "DU/1997/652"⟩, ⟨0, "DU/2000/27"⟩, ⟨21, "DU/1997/939"⟩, ⟨21, "DU/1998/1118"⟩, ⟨21, "DU/1999/399"⟩, ⟨21, "DU/2000/1027"⟩, ⟨21, "DU/2000/1037"⟩, ⟨21, "DU/2000/1252"⟩, ⟨31, "DU/1997/484"⟩, ⟨31, "DU/1997/511"⟩, ⟨31, "DU/2000/693"⟩, ⟨31, "DU/2000/958"⟩, ⟨32, "DU/1996/32"⟩, ⟨32, "DU/1996/496"⟩, ⟨32, "DU/1997/508"⟩, ⟨32, "DU/1997/652"⟩, ⟨32, "DU/2000/27"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/1998/1063"⟩, ⟨21, "DU/1999/95"⟩, ⟨21, "DU/2000/1191"⟩, ⟨21, "DU/2000/1216"⟩, ⟨31, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1310

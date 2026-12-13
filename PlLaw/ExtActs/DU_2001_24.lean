import PlLaw.Ext

/-! DU/2001/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/255" => .obowiazujacy
  | "DU/1991/331" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1993/647" => .obowiazujacy
  | "DU/1993/67" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/567" => .obowiazujacy
  | "DU/1995/299" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/504" => .obowiazujacy
  | "DU/1996/236" => .obowiazujacy
  | "DU/1996/268" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/945" => .uchylony
  | "DU/1998/1119" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/787" => .uchylony
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/1281" => .uchylony
  | "DU/1999/484" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1317" => .uchylony
  | "DU/2000/1323" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/46" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/67" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/903" => .uchylony
  | "DU/2000/946" => .uchylony
  | "DU/2000/988" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1964/93"⟩, ⟨6, "DU/1998/669"⟩, ⟨6, "DU/1998/715"⟩, ⟨6, "DU/2000/702"⟩, ⟨6, "DU/2000/1037"⟩, ⟨6, "DU/2000/1099"⟩, ⟨6, "DU/2000/1315"⟩, ⟨10, "DU/2000/67"⟩, ⟨10, "DU/2000/1041"⟩, ⟨12, "DU/1994/388"⟩, ⟨16, "DU/1997/741"⟩, ⟨22, "DU/1994/567"⟩, ⟨22, "DU/1996/236"⟩, ⟨22, "DU/1997/32"⟩, ⟨22, "DU/2000/442"⟩, ⟨29, "DU/1990/255"⟩, ⟨29, "DU/1991/331"⟩, ⟨29, "DU/1993/67"⟩, ⟨29, "DU/1993/647"⟩, ⟨32, "DU/1995/504"⟩, ⟨32, "DU/1996/268"⟩, ⟨32, "DU/1996/496"⟩, ⟨32, "DU/1996/775"⟩, ⟨32, "DU/1997/349"⟩, ⟨32, "DU/1997/484"⟩, ⟨32, "DU/1998/668"⟩, ⟨32, "DU/1999/484"⟩, ⟨32, "DU/2000/70"⟩, ⟨32, "DU/2000/136"⟩, ⟨32, "DU/2000/1323"⟩, ⟨32, "DU/1991/464"⟩, ⟨33, "DU/1995/433"⟩, ⟨33, "DU/1996/496"⟩, ⟨33, "DU/1997/31"⟩, ⟨33, "DU/1997/506"⟩, ⟨33, "DU/1997/678"⟩, ⟨33, "DU/1998/668"⟩, ⟨33, "DU/1999/964"⟩, ⟨33, "DU/1999/1063"⟩, ⟨33, "DU/2000/70"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1997/754"⟩, ⟨6, "DU/1997/945"⟩, ⟨6, "DU/2000/270"⟩, ⟨6, "DU/2000/1191"⟩, ⟨6, "DU/2000/1216"⟩, ⟨10, "DU/1998/787"⟩, ⟨10, "DU/1998/1119"⟩, ⟨10, "DU/1999/1281"⟩, ⟨10, "DU/2000/46"⟩, ⟨10, "DU/2000/946"⟩, ⟨10, "DU/2000/988"⟩, ⟨10, "DU/2000/1317"⟩, ⟨10, "DU/1994/509"⟩, ⟨12, "DU/2000/903"⟩, ⟨16, "DU/2000/543"⟩, ⟨32, "DU/1995/299"⟩, ⟨32, "DU/2000/550"⟩, ⟨33, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_24

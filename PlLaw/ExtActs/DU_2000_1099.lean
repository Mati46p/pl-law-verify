import PlLaw.Ext

/-! DU/2000/1099: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1099
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/1042" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/945" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1999/1042" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨46, "DU/2000/1037"⟩, ⟨63, "DU/2000/1037"⟩, ⟨71, "DU/1997/348"⟩, ⟨71, "DU/1997/1042"⟩, ⟨71, "DU/1998/594"⟩, ⟨71, "DU/1998/668"⟩, ⟨71, "DU/1998/1126"⟩, ⟨71, "DU/1999/980"⟩, ⟨71, "DU/1999/1042"⟩, ⟨71, "DU/1999/1255"⟩, ⟨71, "DU/2000/555"⟩, ⟨76, "DU/1964/93"⟩, ⟨153, "DU/1964/296"⟩, ⟨162, "DU/2000/1037"⟩, ⟨272, "DU/1964/93"⟩, ⟨325, "DU/2000/1037"⟩, ⟨360, "DU/1964/93"⟩, ⟨361, "DU/1964/93"⟩, ⟨415, "DU/2000/959"⟩, ⟨416, "DU/1997/348"⟩, ⟨416, "DU/1997/1042"⟩, ⟨416, "DU/1998/594"⟩, ⟨416, "DU/1998/668"⟩, ⟨416, "DU/1998/1126"⟩, ⟨416, "DU/1999/980"⟩, ⟨416, "DU/1999/1042"⟩, ⟨416, "DU/1999/1255"⟩, ⟨416, "DU/2000/555"⟩, ⟨416, "DU/2000/1099"⟩, ⟨417, "DU/1998/669"⟩, ⟨417, "DU/1998/715"⟩, ⟨417, "DU/2000/702"⟩, ⟨417, "DU/2000/1037"⟩, ⟨420, "DU/1999/801"⟩, ⟨421, "DU/1999/931"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨71, "DU/2000/489"⟩, ⟨416, "DU/2000/489"⟩, ⟨417, "DU/1997/754"⟩, ⟨417, "DU/1997/945"⟩, ⟨417, "DU/2000/270"⟩, ⟨420, "DU/1997/933"⟩, ⟨421, "DU/1998/1063"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1099

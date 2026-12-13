import PlLaw.Ext

/-! DU/2000/1250: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1250
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1993/598" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/1084" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/407" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/402" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/775" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/1999/903" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/932" => .obowiazujacy
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1997/770"⟩, ⟨10, "DU/1998/668"⟩, ⟨10, "DU/2000/269"⟩, ⟨14, "DU/2000/958"⟩, ⟨14, "DU/2000/1193"⟩, ⟨18, "DU/1960/168"⟩, ⟨162, "DU/1960/168"⟩, ⟨200, "DU/1999/931"⟩, ⟨200, "DU/2000/816"⟩, ⟨200, "DU/2000/1103"⟩, ⟨221, "DU/1997/770"⟩, ⟨221, "DU/1998/668"⟩, ⟨221, "DU/2000/269"⟩, ⟨229, "DU/1999/932"⟩, ⟨233, "DU/1996/496"⟩, ⟨233, "DU/1997/554"⟩, ⟨233, "DU/1999/931"⟩, ⟨239, "DU/1996/496"⟩, ⟨239, "DU/1997/554"⟩, ⟨239, "DU/1999/931"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/1997/117"⟩, ⟨10, "DU/1997/407"⟩, ⟨10, "DU/1997/1026"⟩, ⟨10, "DU/1997/1084"⟩, ⟨10, "DU/1998/1063"⟩, ⟨10, "DU/1999/402"⟩, ⟨10, "DU/1999/802"⟩, ⟨14, "DU/1999/1178"⟩, ⟨78, "DU/2000/489"⟩, ⟨200, "DU/1999/572"⟩, ⟨200, "DU/2000/1216"⟩, ⟨200, "DU/1991/442"⟩, ⟨221, "DU/1997/117"⟩, ⟨221, "DU/1997/407"⟩, ⟨221, "DU/1997/1026"⟩, ⟨221, "DU/1997/1084"⟩, ⟨221, "DU/1998/1063"⟩, ⟨221, "DU/1999/402"⟩, ⟨221, "DU/1999/802"⟩, ⟨222, "DU/1997/1026"⟩, ⟨228, "DU/1999/903"⟩, ⟨233, "DU/1993/598"⟩, ⟨233, "DU/1997/1026"⟩, ⟨233, "DU/1999/775"⟩, ⟨234, "DU/1997/1026"⟩, ⟨237, "DU/1997/1026"⟩, ⟨239, "DU/1993/598"⟩, ⟨239, "DU/1997/1026"⟩, ⟨239, "DU/1999/775"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1250

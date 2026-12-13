import PlLaw.Ext

/-! DU/2002/558: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_558
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1407" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2002/220" => .obowiazujacy
  | "DU/2002/329" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨111, "DU/1974/141"⟩, ⟨112, "DU/1974/141"⟩, ⟨147, "DU/1960/168"⟩, ⟨192, "DU/2002/220"⟩, ⟨192, "DU/1990/95"⟩, ⟨195, "DU/1991/351"⟩, ⟨195, "DU/1994/414"⟩, ⟨195, "DU/1996/496"⟩, ⟨195, "DU/1997/725"⟩, ⟨195, "DU/1997/770"⟩, ⟨195, "DU/1998/668"⟩, ⟨195, "DU/1998/1126"⟩, ⟨195, "DU/2000/1268"⟩, ⟨200, "DU/2001/1407"⟩, ⟨200, "DU/2002/329"⟩, ⟨201, "DU/2002/220"⟩, ⟨201, "DU/1998/576"⟩, ⟨202, "DU/2002/220"⟩, ⟨202, "DU/1998/578"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨192, "DU/2001/1591"⟩, ⟨195, "DU/1994/96"⟩, ⟨195, "DU/2001/1207"⟩, ⟨200, "DU/2001/872"⟩, ⟨200, "DU/1998/577"⟩, ⟨201, "DU/2001/1590"⟩, ⟨202, "DU/2001/1592"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_558

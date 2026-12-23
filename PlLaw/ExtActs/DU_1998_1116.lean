import PlLaw.Ext

/-! DU/1998/1116: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1116
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/150" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/272" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/148" => .obowiazujacy
  | "DU/1996/315" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/589" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/756"⟩, ⟨0, "DU/1998/887"⟩, ⟨32, "DU/1987/180"⟩, ⟨32, "DU/1989/192"⟩, ⟨32, "DU/1990/198"⟩, ⟨33, "DU/1995/59"⟩, ⟨33, "DU/1996/315"⟩, ⟨33, "DU/1997/484"⟩, ⟨33, "DU/1997/589"⟩, ⟨33, "DU/1997/770"⟩, ⟨33, "DU/1998/966"⟩, ⟨33, "DU/1998/1016"⟩, ⟨34, "DU/1996/148"⟩, ⟨34, "DU/1998/668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/468"⟩, ⟨0, "DU/1998/929"⟩, ⟨32, "DU/1966/150"⟩, ⟨33, "DU/1996/402"⟩, ⟨33, "DU/1997/153"⟩, ⟨33, "DU/1997/883"⟩, ⟨34, "DU/1991/272"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1116

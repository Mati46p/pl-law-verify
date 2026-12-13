import PlLaw.Ext

/-! DU/2007/343: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_343
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2003/197" => .uchylony
  | "DU/2005/1631" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2007/217" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2006/1199"⟩, ⟨34, "DU/2006/1200"⟩, ⟨39, "DU/1997/348"⟩, ⟨40, "DU/1997/348"⟩, ⟨96, "DU/2006/1200"⟩, ⟨234, "DU/1960/168"⟩, ⟨304, "DU/1997/348"⟩, ⟨335, "DU/1997/348"⟩, ⟨350, "DU/1997/348"⟩, ⟨409, "DU/2006/1200"⟩, ⟨430, "DU/1997/602"⟩, ⟨487, "DU/1997/348"⟩, ⟨535, "DU/1997/348"⟩, ⟨661, "DU/1997/348"⟩, ⟨679, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/2007/217"⟩, ⟨30, "DU/2003/197"⟩, ⟨30, "DU/1996/404"⟩, ⟨39, "DU/2006/625"⟩, ⟨196, "DU/2005/1631"⟩, ⟨196, "DU/1999/95"⟩, ⟨234, "DU/2000/1071"⟩, ⟨264, "DU/1999/95"⟩, ⟨430, "DU/2005/908"⟩, ⟨453, "DU/1999/95"⟩, ⟨651, "DU/2003/197"⟩, ⟨651, "DU/1996/404"⟩, ⟨661, "DU/2006/625"⟩, ⟨679, "DU/2005/908"⟩, ⟨682, "DU/1996/404"⟩, ⟨700, "DU/1996/404"⟩, ⟨702, "DU/1996/404"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_343

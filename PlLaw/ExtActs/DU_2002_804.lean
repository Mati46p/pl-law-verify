import PlLaw.Ext

/-! DU/2002/804: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_804
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/489" => .uchylony
  | "DU/1997/1026" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/449" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨105, "DU/1966/151"⟩, ⟨108, "DU/1985/60"⟩, ⟨110, "DU/1991/350"⟩, ⟨127, "DU/1997/602"⟩, ⟨138, "DU/1997/926"⟩, ⟨143, "DU/1997/943"⟩, ⟨151, "DU/1999/930"⟩, ⟨152, "DU/1999/930"⟩, ⟨173, "DU/2000/1250"⟩, ⟨176, "DU/2001/1189"⟩, ⟨177, "DU/2001/1353"⟩, ⟨201, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨111, "DU/1996/489"⟩, ⟨114, "DU/1997/117"⟩, ⟨137, "DU/1997/739"⟩, ⟨144, "DU/1997/1026"⟩, ⟨146, "DU/1999/95"⟩, ⟨149, "DU/1999/802"⟩, ⟨151, "DU/1997/117"⟩, ⟨206, "DU/1999/483"⟩, ⟨213, "DU/1998/1014"⟩, ⟨217, "DU/1997/449"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_804

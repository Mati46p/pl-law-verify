import PlLaw.Ext

/-! DU/2001/509: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_509
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1993/46" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/853" => .obowiazujacy
  | "DU/2000/1008" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/5" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/474" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨275, "DU/1974/141"⟩, ⟨338, "DU/1960/168"⟩, ⟨339, "DU/1995/515"⟩, ⟨339, "DU/1997/471"⟩, ⟨339, "DU/1997/679"⟩, ⟨339, "DU/1997/971"⟩, ⟨339, "DU/1998/1126"⟩, ⟨339, "DU/1999/853"⟩, ⟨339, "DU/2000/552"⟩, ⟨339, "DU/2001/508"⟩, ⟨340, "DU/2000/136"⟩, ⟨340, "DU/2000/580"⟩, ⟨340, "DU/2001/474"⟩, ⟨341, "DU/2000/958"⟩, ⟨341, "DU/2000/1193"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨338, "DU/2000/1071"⟩, ⟨339, "DU/1995/368"⟩, ⟨339, "DU/1997/739"⟩, ⟨339, "DU/2000/5"⟩, ⟨339, "DU/2000/704"⟩, ⟨339, "DU/2000/1008"⟩, ⟨340, "DU/1997/883"⟩, ⟨340, "DU/2000/1216"⟩, ⟨341, "DU/1999/1178"⟩, ⟨355, "DU/1993/46"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_509

import PlLaw.Ext

/-! DU/2001/1784: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1784
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/262" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1991/443" => .obowiazujacy
  | "DU/1993/1" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/701" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1997/469" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/938" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1065" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/648" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1981/101"⟩, ⟨0, "DU/1982/214"⟩, ⟨0, "DU/1987/123"⟩, ⟨0, "DU/1989/178"⟩, ⟨0, "DU/1991/443"⟩, ⟨0, "DU/1995/701"⟩, ⟨0, "DU/1996/350"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1998/1016"⟩, ⟨0, "DU/1998/1065"⟩, ⟨0, "DU/1999/1255"⟩, ⟨0, "DU/2000/69"⟩, ⟨0, "DU/2000/552"⟩, ⟨3, "DU/1997/938"⟩, ⟨3, "DU/2000/648"⟩, ⟨3, "DU/2000/718"⟩, ⟨3, "DU/2000/1252"⟩, ⟨3, "DU/2001/64"⟩, ⟨3, "DU/2001/1189"⟩, ⟨4, "DU/1999/1255"⟩, ⟨4, "DU/2000/239"⟩, ⟨4, "DU/2001/924"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1985/98"⟩, ⟨0, "DU/1985/262"⟩, ⟨0, "DU/1993/1"⟩, ⟨0, "DU/1995/163"⟩, ⟨0, "DU/1996/402"⟩, ⟨0, "DU/1996/647"⟩, ⟨0, "DU/1997/469"⟩, ⟨0, "DU/1997/883"⟩, ⟨3, "DU/1998/1063"⟩, ⟨4, "DU/2001/1080"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1784

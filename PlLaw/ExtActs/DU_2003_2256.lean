import PlLaw.Ext

/-! DU/2003/2256: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2256
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1996/42" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1787" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1802" => .obowiazujacy
  | "DU/2002/206" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨60, "DU/2002/1802"⟩, ⟨112, "DU/1996/42"⟩, ⟨112, "DU/1997/770"⟩, ⟨112, "DU/2000/1193"⟩, ⟨117, "DU/1996/703"⟩, ⟨122, "DU/1997/769"⟩, ⟨127, "DU/1997/753"⟩, ⟨140, "DU/1998/1125"⟩, ⟨140, "DU/2001/1070"⟩, ⟨144, "DU/2001/1071"⟩, ⟨144, "DU/2001/1787"⟩, ⟨144, "DU/2002/1271"⟩, ⟨144, "DU/2002/1802"⟩, ⟨147, "DU/2002/1271"⟩, ⟨152, "DU/2002/1271"⟩, ⟨153, "DU/1997/926"⟩, ⟨154, "DU/1999/1255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨60, "DU/2002/206"⟩, ⟨60, "DU/1985/138"⟩, ⟨122, "DU/2001/209"⟩, ⟨143, "DU/1999/483"⟩, ⟨147, "DU/2001/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2256

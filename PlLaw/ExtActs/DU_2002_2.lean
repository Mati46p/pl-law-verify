import PlLaw.Ext

/-! DU/2002/2: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_2
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1194" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1643" => .uchylony
  | "DU/2001/209" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1189"⟩, ⟨0, "DU/1997/769"⟩, ⟨14, "DU/1997/770"⟩, ⟨14, "DU/2000/1194"⟩, ⟨34, "DU/2000/958"⟩, ⟨34, "DU/2000/1193"⟩, ⟨34, "DU/2001/509"⟩, ⟨34, "DU/2001/1115"⟩, ⟨39, "DU/2001/1189"⟩, ⟨39, "DU/1997/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/209"⟩, ⟨34, "DU/1999/1178"⟩, ⟨34, "DU/2001/679"⟩, ⟨34, "DU/2001/1643"⟩, ⟨39, "DU/2001/209"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_2

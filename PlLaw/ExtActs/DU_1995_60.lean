import PlLaw.Ext

/-! DU/1995/60: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_60
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/60" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1839" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/594" => .obowiazujacy
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1378"⟩, ⟨0, "DU/1995/60"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/1996/719"⟩, ⟨2, "DU/1997/504"⟩, ⟨3, "DU/1997/770"⟩, ⟨4, "DU/1997/690"⟩, ⟨5, "DU/1997/1044"⟩, ⟨6, "DU/1999/243"⟩, ⟨7, "DU/1999/702"⟩, ⟨8, "DU/2000/1315"⟩, ⟨8, "DU/2004/594"⟩, ⟨9, "DU/2001/744"⟩, ⟨10, "DU/2001/746"⟩, ⟨11, "DU/2003/962"⟩, ⟨12, "DU/2003/1839"⟩, ⟨13, "DU/2004/867"⟩, ⟨14, "DU/2004/1291"⟩, ⟨16, "DU/1996/719"⟩, ⟨17, "DU/1997/504"⟩, ⟨18, "DU/1997/770"⟩, ⟨19, "DU/1997/690"⟩, ⟨20, "DU/1997/1044"⟩, ⟨21, "DU/1999/243"⟩, ⟨22, "DU/1999/702"⟩, ⟨23, "DU/2000/1315"⟩, ⟨23, "DU/2004/594"⟩, ⟨24, "DU/2001/744"⟩, ⟨25, "DU/2001/746"⟩, ⟨26, "DU/2003/962"⟩, ⟨27, "DU/2003/1839"⟩, ⟨28, "DU/2004/867"⟩, ⟨29, "DU/2004/1291"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1172"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_60

import PlLaw.Ext

/-! DU/2013/1446: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1446
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2011/721" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2012/647" => .uchylony
  | "DU/2013/1247" => .obowiazujacy
  | "DU/2013/260" => .uchylony
  | "DU/2013/482" => .uchylony
  | "DU/2013/829" => .obowiazujacy
  | "DU/2013/843" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨14, "DU/2013/829"⟩, ⟨14, "DU/2013/1247"⟩, ⟨14, "DU/1971/114"⟩, ⟨17, "DU/2013/843"⟩, ⟨17, "DU/1985/60"⟩, ⟨27, "DU/1997/776"⟩, ⟨33, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1137"⟩, ⟨14, "DU/2013/482"⟩, ⟨17, "DU/2013/260"⟩, ⟨27, "DU/2011/721"⟩, ⟨33, "DU/2012/647"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1446

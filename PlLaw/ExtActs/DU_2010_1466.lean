import PlLaw.Ext

/-! DU/2010/1466: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1466
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2007/115" => .uchylony
  | "DU/2007/874" => .uchylony
  | "DU/2008/848" => .uchylony
  | "DU/2010/1018" => .obowiazujacy
  | "DU/2010/275" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨13, "DU/1971/114"⟩, ⟨16, "DU/1985/60"⟩, ⟨17, "DU/2001/1148"⟩, ⟨20, "DU/2001/1371"⟩, ⟨47, "DU/2010/1018"⟩, ⟨48, "DU/2001/1371"⟩, ⟨49, "DU/2001/1371"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/908"⟩, ⟨13, "DU/2010/275"⟩, ⟨16, "DU/2007/115"⟩, ⟨17, "DU/2008/848"⟩, ⟨20, "DU/2007/874"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1466

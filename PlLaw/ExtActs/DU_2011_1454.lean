import PlLaw.Ext

/-! DU/2011/1454: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1454
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/272" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/601" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/854" => .uchylony
  | "DU/2004/879" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2007/874" => .uchylony
  | "DU/2008/848" => .uchylony
  | "DU/2010/1466" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1371"⟩, ⟨25, "DU/1984/272"⟩, ⟨29, "DU/1991/234"⟩, ⟨30, "DU/1997/602"⟩, ⟨43, "DU/2001/1148"⟩, ⟨44, "DU/2004/879"⟩, ⟨59, "DU/2010/1466"⟩, ⟨62, "DU/2011/1367"⟩, ⟨63, "DU/2011/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/874"⟩, ⟨25, "DU/2000/601"⟩, ⟨29, "DU/2001/854"⟩, ⟨30, "DU/2005/908"⟩, ⟨43, "DU/2008/848"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1454

import PlLaw.Ext

/-! DU/2010/1018: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1018
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2005/1954" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2007/115" => .uchylony
  | "DU/2007/251" => .uchylony
  | "DU/2008/150" => .uchylony
  | "DU/2010/275" => .uchylony
  | "DU/2010/672" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨31, "DU/1964/296"⟩, ⟨32, "DU/1966/151"⟩, ⟨33, "DU/2010/672"⟩, ⟨33, "DU/2010/1017"⟩, ⟨33, "DU/1971/114"⟩, ⟨44, "DU/1985/60"⟩, ⟨45, "DU/1997/553"⟩, ⟨48, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/908"⟩, ⟨32, "DU/2005/1954"⟩, ⟨33, "DU/2010/275"⟩, ⟨44, "DU/2007/115"⟩, ⟨48, "DU/2008/150"⟩, ⟨54, "DU/2007/251"⟩, ⟨54, "DU/2001/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1018

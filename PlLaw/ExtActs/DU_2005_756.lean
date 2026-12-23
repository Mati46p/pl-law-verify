import PlLaw.Ext

/-! DU/2005/756: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_756
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2002/1440" => .uchylony
  | "DU/2003/1304" => .obowiazujacy
  | "DU/2003/1452" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/515" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/113" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨0, "DU/2005/113"⟩, ⟨109, "DU/1971/114"⟩, ⟨110, "DU/2003/1304"⟩, ⟨110, "DU/2003/1452"⟩, ⟨110, "DU/1992/254"⟩, ⟨111, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨110, "DU/2002/1440"⟩, ⟨110, "DU/2003/1966"⟩, ⟨111, "DU/2003/515"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_756

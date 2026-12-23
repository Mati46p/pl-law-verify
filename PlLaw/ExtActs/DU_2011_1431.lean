import PlLaw.Ext

/-! DU/2011/1431: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1431
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1973/152" => .obowiazujacy
  | "DU/1983/223" => .uchylony
  | "DU/1995/443" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2007/765" => .uchylony
  | "DU/2008/848" => .uchylony
  | "DU/2010/275" => .uchylony
  | "DU/2010/594" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/557"⟩, ⟨142, "DU/1971/114"⟩, ⟨146, "DU/1995/443"⟩, ⟨146, "DU/2003/2272"⟩, ⟨146, "DU/1973/152"⟩, ⟨147, "DU/1997/553"⟩, ⟨160, "DU/1997/555"⟩, ⟨164, "DU/1999/930"⟩, ⟨174, "DU/2001/1148"⟩, ⟨175, "DU/2005/1398"⟩, ⟨179, "DU/2005/1485"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨142, "DU/2010/275"⟩, ⟨146, "DU/1983/223"⟩, ⟨164, "DU/2007/765"⟩, ⟨174, "DU/2008/848"⟩, ⟨175, "DU/2010/594"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1431

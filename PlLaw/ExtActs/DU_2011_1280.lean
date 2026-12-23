import PlLaw.Ext

/-! DU/2011/1280: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1280
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/525" => .uchylony
  | "DU/2007/1366" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2008/848" => .uchylony
  | "DU/2009/504" => .obowiazujacy
  | "DU/2009/67" => .uchylony
  | "DU/2010/1021" => .obowiazujacy
  | "DU/2010/1108" => .obowiazujacy
  | "DU/2010/275" => .uchylony
  | "DU/2010/857" => .obowiazujacy
  | "DU/2010/960" => .uchylony
  | "DU/2011/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/504"⟩, ⟨0, "DU/2010/857"⟩, ⟨0, "DU/2010/1021"⟩, ⟨57, "DU/1971/114"⟩, ⟨60, "DU/1990/179"⟩, ⟨65, "DU/2010/1108"⟩, ⟨65, "DU/2011/255"⟩, ⟨65, "DU/1990/461"⟩, ⟨66, "DU/1997/553"⟩, ⟨73, "DU/1997/555"⟩, ⟨85, "DU/1997/557"⟩, ⟨86, "DU/1999/549"⟩, ⟨89, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨57, "DU/2010/275"⟩, ⟨60, "DU/2007/277"⟩, ⟨65, "DU/2009/67"⟩, ⟨86, "DU/2004/525"⟩, ⟨89, "DU/2008/848"⟩, ⟨94, "DU/2010/960"⟩, ⟨94, "DU/2007/1366"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1280

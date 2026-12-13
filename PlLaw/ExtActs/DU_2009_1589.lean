import PlLaw.Ext

/-! DU/2009/1589: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1589
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2007/277" => .uchylony
  | "DU/2007/756" => .uchylony
  | "DU/2007/765" => .uchylony
  | "DU/2008/848" => .uchylony
  | "DU/2008/888" => .obowiazujacy
  | "DU/2009/1149" => .obowiazujacy
  | "DU/2009/1474" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/553"⟩, ⟨47, "DU/1997/555"⟩, ⟨78, "DU/1997/557"⟩, ⟨98, "DU/1999/930"⟩, ⟨104, "DU/2008/888"⟩, ⟨104, "DU/1971/114"⟩, ⟨113, "DU/1990/179"⟩, ⟨114, "DU/1997/554"⟩, ⟨114, "DU/1997/1083"⟩, ⟨114, "DU/1998/715"⟩, ⟨114, "DU/2009/1149"⟩, ⟨115, "DU/2001/1148"⟩, ⟨119, "DU/2005/1493"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨98, "DU/2007/765"⟩, ⟨104, "DU/2007/756"⟩, ⟨104, "DU/2009/1474"⟩, ⟨113, "DU/2007/277"⟩, ⟨115, "DU/2008/848"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1589

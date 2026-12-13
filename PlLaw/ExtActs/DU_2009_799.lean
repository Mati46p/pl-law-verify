import PlLaw.Ext

/-! DU/2009/799: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_799
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2007/1186" => .uchylony
  | "DU/2007/1702" => .uchylony
  | "DU/2008/1346" => .obowiazujacy
  | "DU/2008/1463" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/65" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2004/897"⟩, ⟨87, "DU/2004/897"⟩, ⟨100, "DU/2004/535"⟩, ⟨136, "DU/2004/897"⟩, ⟨137, "DU/1960/168"⟩, ⟨148, "DU/2008/1505"⟩, ⟨148, "DU/2009/100"⟩, ⟨148, "DU/2009/792"⟩, ⟨148, "DU/2004/386"⟩, ⟨152, "DU/1997/926"⟩, ⟨207, "DU/2004/897"⟩, ⟨271, "DU/1997/769"⟩, ⟨276, "DU/2006/1225"⟩, ⟨276, "DU/2008/1346"⟩, ⟨276, "DU/2008/1463"⟩, ⟨276, "DU/2008/1570"⟩, ⟨280, "DU/2008/1505"⟩, ⟨280, "DU/2009/100"⟩, ⟨280, "DU/2009/792"⟩, ⟨280, "DU/2004/386"⟩, ⟨285, "DU/2004/897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2009/65"⟩, ⟨148, "DU/2007/1702"⟩, ⟨152, "DU/2005/60"⟩, ⟨271, "DU/2007/1186"⟩, ⟨280, "DU/2007/1702"⟩, ⟨285, "DU/2009/65"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_799

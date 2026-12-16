import PlLaw.Ext

/-! DU/2010/146: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_146
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/873"⟩, ⟨88, "DU/1990/95"⟩, ⟨89, "DU/1991/350"⟩, ⟨95, "DU/1993/34"⟩, ⟨96, "DU/1997/769"⟩, ⟨99, "DU/1997/741"⟩, ⟨100, "DU/1997/776"⟩, ⟨101, "DU/1997/943"⟩, ⟨104, "DU/1998/576"⟩, ⟨105, "DU/1998/578"⟩, ⟨106, "DU/1998/930"⟩, ⟨110, "DU/2004/593"⟩, ⟨123, "DU/2005/1398"⟩, ⟨124, "DU/2005/1485"⟩, ⟨125, "DU/2005/1493"⟩, ⟨126, "DU/2006/651"⟩, ⟨127, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨119, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_146

import PlLaw.Ext

/-! DU/2014/822: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_822
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/574" => .uchylony
  | "DU/2004/94" => .uchylony
  | "DU/2004/95" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/230"⟩, ⟨12, "DU/1983/173"⟩, ⟨17, "DU/1994/414"⟩, ⟨18, "DU/1997/602"⟩, ⟨24, "DU/1997/741"⟩, ⟨25, "DU/1997/884"⟩, ⟨31, "DU/2000/1321"⟩, ⟨32, "DU/2001/86"⟩, ⟨38, "DU/2001/627"⟩, ⟨39, "DU/2001/747"⟩, ⟨40, "DU/2002/110"⟩, ⟨46, "DU/2001/1381"⟩, ⟨49, "DU/2002/1360"⟩, ⟨53, "DU/2004/95"⟩, ⟨64, "DU/2005/202"⟩, ⟨65, "DU/2008/1227"⟩, ⟨66, "DU/2013/455"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨45, "DU/2001/1229"⟩, ⟨54, "DU/2004/94"⟩, ⟨55, "DU/2004/574"⟩, ⟨63, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_822

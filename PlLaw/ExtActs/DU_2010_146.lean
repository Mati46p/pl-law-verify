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
  | "DU/2000/176" => .uchylony
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2531" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/1186" => .uchylony
  | "DU/2007/437" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2008/92" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1362" => .uchylony
  | "DU/2009/1589" => .obowiazujacy
  | "DU/2009/1706" => .obowiazujacy
  | "DU/2009/742" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/873"⟩, ⟨86, "DU/1990/95"⟩, ⟨87, "DU/1991/350"⟩, ⟨93, "DU/1993/34"⟩, ⟨94, "DU/1997/769"⟩, ⟨97, "DU/1997/741"⟩, ⟨98, "DU/1997/776"⟩, ⟨99, "DU/1997/943"⟩, ⟨102, "DU/1998/576"⟩, ⟨103, "DU/1998/578"⟩, ⟨104, "DU/1998/930"⟩, ⟨108, "DU/2009/1551"⟩, ⟨108, "DU/2009/1706"⟩, ⟨108, "DU/2009/1738"⟩, ⟨108, "DU/2004/593"⟩, ⟨121, "DU/2005/1398"⟩, ⟨122, "DU/2005/1485"⟩, ⟨123, "DU/2005/1493"⟩, ⟨123, "DU/2009/1589"⟩, ⟨124, "DU/2006/651"⟩, ⟨124, "DU/2009/742"⟩, ⟨125, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨86, "DU/2001/1591"⟩, ⟨87, "DU/2000/176"⟩, ⟨93, "DU/2004/2531"⟩, ⟨94, "DU/2007/1186"⟩, ⟨97, "DU/2004/2603"⟩, ⟨98, "DU/2008/92"⟩, ⟨99, "DU/2007/437"⟩, ⟨102, "DU/2001/1590"⟩, ⟨103, "DU/2001/1592"⟩, ⟨108, "DU/2009/1362"⟩, ⟨117, "DU/2008/415"⟩, ⟨117, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_146

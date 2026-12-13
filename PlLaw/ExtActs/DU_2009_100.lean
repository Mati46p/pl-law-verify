import PlLaw.Ext

/-! DU/2009/100: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_100
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2005/1420" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2007/115" => .uchylony
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2007/1366" => .uchylony
  | "DU/2007/1655" => .uchylony
  | "DU/2007/1700" => .uchylony
  | "DU/2007/1702" => .uchylony
  | "DU/2007/89" => .uchylony
  | "DU/2007/94" => .uchylony
  | "DU/2007/984" => .obowiazujacy
  | "DU/2008/1058" => .obowiazujacy
  | "DU/2008/1069" => .uchylony
  | "DU/2008/1370" => .obowiazujacy
  | "DU/2008/1420" => .uchylony
  | "DU/2008/150" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/101" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1964/93"⟩, ⟨23, "DU/2008/1058"⟩, ⟨23, "DU/2008/1505"⟩, ⟨69, "DU/1964/93"⟩, ⟨77, "DU/2006/1658"⟩, ⟨77, "DU/2007/984"⟩, ⟨77, "DU/2008/1370"⟩, ⟨85, "DU/1985/60"⟩, ⟨89, "DU/1991/350"⟩, ⟨94, "DU/2008/1505"⟩, ⟨94, "DU/1991/464"⟩, ⟨95, "DU/1992/86"⟩, ⟨102, "DU/1997/43"⟩, ⟨103, "DU/1997/741"⟩, ⟨108, "DU/2001/627"⟩, ⟨109, "DU/2003/789"⟩, ⟨110, "DU/2003/873"⟩, ⟨111, "DU/2008/1505"⟩, ⟨111, "DU/2004/386"⟩, ⟨113, "DU/2005/2251"⟩, ⟨113, "DU/2007/136"⟩, ⟨114, "DU/2006/1658"⟩, ⟨114, "DU/2007/984"⟩, ⟨114, "DU/2008/1370"⟩, ⟨115, "DU/2006/1829"⟩, ⟨116, "DU/2007/1219"⟩, ⟨116, "DU/2008/1058"⟩, ⟨124, "DU/2008/1058"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨22, "DU/2009/101"⟩, ⟨23, "DU/2007/1655"⟩, ⟨23, "DU/2008/1420"⟩, ⟨23, "DU/2004/177"⟩, ⟨48, "DU/2004/177"⟩, ⟨85, "DU/2007/115"⟩, ⟨89, "DU/2000/176"⟩, ⟨93, "DU/2007/89"⟩, ⟨93, "DU/1991/408"⟩, ⟨94, "DU/2007/1700"⟩, ⟨95, "DU/2000/654"⟩, ⟨103, "DU/2004/2603"⟩, ⟨108, "DU/2008/150"⟩, ⟨109, "DU/2007/94"⟩, ⟨111, "DU/2007/1702"⟩, ⟨112, "DU/2005/2104"⟩, ⟨117, "DU/2008/1069"⟩, ⟨117, "DU/2007/1366"⟩, ⟨124, "DU/2005/1420"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_100

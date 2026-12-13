import PlLaw.Ext

/-! DU/2009/340: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_340
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1502" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1266" => .uchylony
  | "DU/2004/1711" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2006/1118" => .uchylony
  | "DU/2006/696" => .uchylony
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/1700" => .uchylony
  | "DU/2007/921" => .uchylony
  | "DU/2008/1058" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/901" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2008/901"⟩, ⟨7, "DU/2007/1219"⟩, ⟨7, "DU/2008/1058"⟩, ⟨7, "DU/2009/100"⟩, ⟨9, "DU/2002/1112"⟩, ⟨10, "DU/2002/1112"⟩, ⟨11, "DU/2002/1112"⟩, ⟨29, "DU/1994/414"⟩, ⟨30, "DU/1991/131"⟩, ⟨31, "DU/2008/1227"⟩, ⟨31, "DU/2008/1505"⟩, ⟨32, "DU/2002/1112"⟩, ⟨37, "DU/2005/1399"⟩, ⟨46, "DU/2002/1112"⟩, ⟨78, "DU/1997/741"⟩, ⟨86, "DU/1966/151"⟩, ⟨93, "DU/1960/168"⟩, ⟨94, "DU/1960/168"⟩, ⟨95, "DU/1994/414"⟩, ⟨97, "DU/1991/444"⟩, ⟨97, "DU/2002/1112"⟩, ⟨99, "DU/2002/1112"⟩, ⟨100, "DU/2004/880"⟩, ⟨100, "DU/2002/1112"⟩, ⟨101, "DU/1995/78"⟩, ⟨103, "DU/1966/151"⟩, ⟨106, "DU/2003/717"⟩, ⟨107, "DU/1960/168"⟩, ⟨109, "DU/1997/741"⟩, ⟨119, "DU/1997/741"⟩, ⟨130, "DU/2002/1112"⟩, ⟨135, "DU/1994/414"⟩, ⟨147, "DU/2002/1112"⟩, ⟨167, "DU/1991/444"⟩, ⟨168, "DU/2008/1505"⟩, ⟨168, "DU/2009/100"⟩, ⟨168, "DU/1991/464"⟩, ⟨169, "DU/1997/741"⟩, ⟨173, "DU/2002/1112"⟩, ⟨181, "DU/2008/1227"⟩, ⟨181, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2004/1711"⟩, ⟨6, "DU/1996/405"⟩, ⟨9, "DU/2006/696"⟩, ⟨29, "DU/2006/1118"⟩, ⟨30, "DU/2003/1502"⟩, ⟨37, "DU/2007/921"⟩, ⟨49, "DU/2005/2019"⟩, ⟨49, "DU/2001/1229"⟩, ⟨78, "DU/2004/2603"⟩, ⟨86, "DU/2005/1954"⟩, ⟨97, "DU/2005/435"⟩, ⟨101, "DU/2004/1266"⟩, ⟨107, "DU/2000/1071"⟩, ⟨167, "DU/2005/435"⟩, ⟨168, "DU/2007/1700"⟩, ⟨169, "DU/2004/2603"⟩, ⟨173, "DU/2006/696"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_340

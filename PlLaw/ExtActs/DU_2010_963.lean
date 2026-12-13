import PlLaw.Ext

/-! DU/2010/963: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_963
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1419" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2006/1118" => .uchylony
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2007/1700" => .uchylony
  | "DU/2007/921" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1237" => .obowiazujacy
  | "DU/2008/1475" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1220" => .uchylony
  | "DU/2009/1380" => .uchylony
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/179" => .uchylony
  | "DU/2010/651" => .uchylony
  | "DU/2010/675" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2009/100"⟩, ⟨4, "DU/2010/675"⟩, ⟨5, "DU/2010/675"⟩, ⟨5, "DU/1997/741"⟩, ⟨11, "DU/1960/168"⟩, ⟨12, "DU/1960/168"⟩, ⟨21, "DU/1994/414"⟩, ⟨23, "DU/2005/1399"⟩, ⟨23, "DU/2009/504"⟩, ⟨27, "DU/2003/1568"⟩, ⟨32, "DU/2010/353"⟩, ⟨32, "DU/1991/351"⟩, ⟨32, "DU/2001/627"⟩, ⟨33, "DU/1997/44"⟩, ⟨34, "DU/2004/880"⟩, ⟨36, "DU/2008/1227"⟩, ⟨57, "DU/1997/741"⟩, ⟨59, "DU/2003/717"⟩, ⟨63, "DU/1960/168"⟩, ⟨98, "DU/1994/414"⟩, ⟨100, "DU/2003/717"⟩, ⟨102, "DU/1960/168"⟩, ⟨103, "DU/1960/168"⟩, ⟨104, "DU/1994/414"⟩, ⟨106, "DU/2008/1227"⟩, ⟨111, "DU/2006/1600"⟩, ⟨111, "DU/2008/1237"⟩, ⟨111, "DU/2008/1475"⟩, ⟨126, "DU/1997/741"⟩, ⟨139, "DU/1997/741"⟩, ⟨155, "DU/1994/414"⟩, ⟨171, "DU/1991/444"⟩, ⟨178, "DU/1997/741"⟩, ⟨180, "DU/2002/1270"⟩, ⟨185, "DU/1991/444"⟩, ⟨186, "DU/1991/464"⟩, ⟨189, "DU/2010/675"⟩, ⟨189, "DU/1997/741"⟩, ⟨193, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2010/651"⟩, ⟨21, "DU/2006/1118"⟩, ⟨23, "DU/2007/921"⟩, ⟨32, "DU/2009/1380"⟩, ⟨32, "DU/2008/150"⟩, ⟨33, "DU/2010/179"⟩, ⟨34, "DU/2009/1220"⟩, ⟨111, "DU/2005/1419"⟩, ⟨140, "DU/2005/1419"⟩, ⟨171, "DU/2005/435"⟩, ⟨185, "DU/2005/435"⟩, ⟨186, "DU/2007/1700"⟩, ⟨189, "DU/2010/651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_963

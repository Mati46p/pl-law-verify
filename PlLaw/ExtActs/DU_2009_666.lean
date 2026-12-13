import PlLaw.Ext

/-! DU/2009/666: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_666
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/631" => .uchylony
  | "DU/2005/1458" => .obowiazujacy
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/1495" => .uchylony
  | "DU/2005/2008" => .uchylony
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2006/1042" => .obowiazujacy
  | "DU/2006/1118" => .uchylony
  | "DU/2006/501" => .obowiazujacy
  | "DU/2007/1095" => .uchylony
  | "DU/2007/251" => .uchylony
  | "DU/2007/287" => .uchylony
  | "DU/2007/607" => .uchylony
  | "DU/2007/621" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1464" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/817" => .obowiazujacy
  | "DU/2009/97" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨29, "DU/2006/1042"⟩, ⟨29, "DU/2008/1464"⟩, ⟨29, "DU/2009/97"⟩, ⟨29, "DU/2001/627"⟩, ⟨29, "DU/1996/622"⟩, ⟨42, "DU/2008/1464"⟩, ⟨157, "DU/2005/1462"⟩, ⟨157, "DU/2008/1227"⟩, ⟨170, "DU/2005/565"⟩, ⟨170, "DU/2006/65"⟩, ⟨170, "DU/2006/501"⟩, ⟨170, "DU/2008/817"⟩, ⟨186, "DU/1960/168"⟩, ⟨276, "DU/1997/926"⟩, ⟨291, "DU/2003/717"⟩, ⟨308, "DU/1994/414"⟩, ⟨351, "DU/2001/627"⟩, ⟨394, "DU/2005/565"⟩, ⟨474, "DU/1997/926"⟩, ⟨476, "DU/1991/335"⟩, ⟨477, "DU/1991/350"⟩, ⟨478, "DU/1992/86"⟩, ⟨479, "DU/2006/1042"⟩, ⟨479, "DU/2008/1464"⟩, ⟨479, "DU/2009/97"⟩, ⟨479, "DU/1996/622"⟩, ⟨482, "DU/2001/25"⟩, ⟨486, "DU/2001/627"⟩, ⟨490, "DU/2001/639"⟩, ⟨491, "DU/2001/639"⟩, ⟨520, "DU/2005/202"⟩, ⟨520, "DU/2005/1458"⟩, ⟨520, "DU/2007/1236"⟩, ⟨526, "DU/2008/1464"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/2007/251"⟩, ⟨21, "DU/2001/628"⟩, ⟨29, "DU/2008/150"⟩, ⟨29, "DU/2005/2008"⟩, ⟨38, "DU/2007/1095"⟩, ⟨38, "DU/2004/1807"⟩, ⟨42, "DU/2005/1495"⟩, ⟨57, "DU/2001/628"⟩, ⟨149, "DU/2004/1807"⟩, ⟨157, "DU/2004/631"⟩, ⟨157, "DU/2007/621"⟩, ⟨160, "DU/2005/1495"⟩, ⟨276, "DU/2005/60"⟩, ⟨306, "DU/2001/628"⟩, ⟨307, "DU/2001/628"⟩, ⟨308, "DU/2006/1118"⟩, ⟨309, "DU/2001/628"⟩, ⟨359, "DU/2001/628"⟩, ⟨360, "DU/2001/628"⟩, ⟨476, "DU/2007/287"⟩, ⟨477, "DU/2000/176"⟩, ⟨478, "DU/2000/654"⟩, ⟨479, "DU/2005/2008"⟩, ⟨483, "DU/2007/251"⟩, ⟨483, "DU/2001/628"⟩, ⟨486, "DU/2008/150"⟩, ⟨490, "DU/2007/607"⟩, ⟨523, "DU/2005/2104"⟩, ⟨526, "DU/2005/1495"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_666

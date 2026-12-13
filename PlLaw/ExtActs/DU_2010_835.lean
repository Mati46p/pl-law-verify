import PlLaw.Ext

/-! DU/2010/835: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_835
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/690" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/906" => .obowiazujacy
  | "DU/2001/907" => .obowiazujacy
  | "DU/2003/1115" => .uchylony
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2571" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1381" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2007/1095" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | "DU/2008/92" => .uchylony
  | "DU/2009/1035" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1380" => .uchylony
  | "DU/2009/309" => .obowiazujacy
  | "DU/2009/545" => .obowiazujacy
  | "DU/2009/768" => .uchylony
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/307" => .uchylony
  | "DU/2010/352" => .obowiazujacy
  | "DU/2010/473" => .obowiazujacy
  | "DU/2010/526" => .uchylony
  | "DU/2010/620" => .obowiazujacy
  | "DU/2010/651" => .uchylony
  | "DU/2010/655" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2001/906"⟩, ⟨9, "DU/1960/168"⟩, ⟨13, "DU/2010/675"⟩, ⟨13, "DU/1997/741"⟩, ⟨14, "DU/1997/741"⟩, ⟨22, "DU/2008/1227"⟩, ⟨33, "DU/2008/1227"⟩, ⟨34, "DU/1960/168"⟩, ⟨53, "DU/1997/776"⟩, ⟨90, "DU/2001/906"⟩, ⟨117, "DU/2006/1121"⟩, ⟨119, "DU/2009/1240"⟩, ⟨119, "DU/2010/146"⟩, ⟨119, "DU/2010/620"⟩, ⟨121, "DU/1999/690"⟩, ⟨121, "DU/2001/907"⟩, ⟨121, "DU/2009/545"⟩, ⟨122, "DU/1999/690"⟩, ⟨124, "DU/1996/32"⟩, ⟨125, "DU/1996/32"⟩, ⟨126, "DU/1996/32"⟩, ⟨128, "DU/2006/1844"⟩, ⟨128, "DU/2009/309"⟩, ⟨128, "DU/2009/545"⟩, ⟨138, "DU/1983/207"⟩, ⟨142, "DU/2010/352"⟩, ⟨142, "DU/2010/473"⟩, ⟨142, "DU/2010/655"⟩, ⟨142, "DU/1991/350"⟩, ⟨142, "DU/1992/86"⟩, ⟨143, "DU/1998/930"⟩, ⟨145, "DU/1991/350"⟩, ⟨146, "DU/1991/350"⟩, ⟨147, "DU/1997/926"⟩, ⟨147, "DU/2001/906"⟩, ⟨157, "DU/2001/906"⟩, ⟨158, "DU/2001/906"⟩, ⟨159, "DU/2010/353"⟩, ⟨159, "DU/1991/351"⟩, ⟨161, "DU/2009/1240"⟩, ⟨162, "DU/2009/1240"⟩, ⟨163, "DU/2009/1240"⟩, ⟨169, "DU/1994/627"⟩, ⟨171, "DU/1994/627"⟩, ⟨176, "DU/2009/1240"⟩, ⟨177, "DU/1994/627"⟩, ⟨182, "DU/2010/351"⟩, ⟨193, "DU/2006/1381"⟩, ⟨199, "DU/2009/1240"⟩, ⟨199, "DU/2010/146"⟩, ⟨199, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2000/1071"⟩, ⟨13, "DU/2010/651"⟩, ⟨18, "DU/2005/2019"⟩, ⟨18, "DU/2001/1229"⟩, ⟨19, "DU/2001/1229"⟩, ⟨20, "DU/2001/1229"⟩, ⟨21, "DU/2001/1229"⟩, ⟨53, "DU/2008/92"⟩, ⟨76, "DU/2008/415"⟩, ⟨76, "DU/2004/1001"⟩, ⟨124, "DU/2003/1115"⟩, ⟨138, "DU/2009/768"⟩, ⟨142, "DU/2010/307"⟩, ⟨142, "DU/2000/654"⟩, ⟨147, "DU/2005/60"⟩, ⟨157, "DU/2010/526"⟩, ⟨157, "DU/2003/1966"⟩, ⟨159, "DU/2009/1380"⟩, ⟨169, "DU/2004/2571"⟩, ⟨179, "DU/2007/1095"⟩, ⟨179, "DU/2009/1035"⟩, ⟨179, "DU/2004/1807"⟩, ⟨181, "DU/2009/1035"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_835

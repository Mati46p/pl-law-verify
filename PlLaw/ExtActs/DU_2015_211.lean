import PlLaw.Ext

/-! DU/2015/211: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_211
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2004/1267" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/744" => .uchylony
  | "DU/2011/1054" => .uchylony
  | "DU/2011/214" => .uchylony
  | "DU/2011/278" => .obowiazujacy
  | "DU/2012/1137" => .uchylony
  | "DU/2012/361" => .uchylony
  | "DU/2012/362" => .obowiazujacy
  | "DU/2012/749" => .uchylony
  | "DU/2012/931" => .uchylony
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2013/1404" => .uchylony
  | "DU/2013/1414" => .uchylony
  | "DU/2013/267" => .uchylony
  | "DU/2013/727" => .uchylony
  | "DU/2014/1111" => .uchylony
  | "DU/2014/1195" => .obowiazujacy
  | "DU/2014/1199" => .obowiazujacy
  | "DU/2014/1215" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/1619" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/183" => .obowiazujacy
  | "DU/2014/29" => .obowiazujacy
  | "DU/2014/511" => .uchylony
  | "DU/2014/621" => .uchylony
  | "DU/2014/669" => .uchylony
  | "DU/2014/752" => .uchylony
  | "DU/2014/851" => .uchylony
  | "DU/2015/86" => .uchylony
  | "DU/2015/87" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨96, "DU/2014/183"⟩, ⟨96, "DU/2014/1195"⟩, ⟨96, "DU/1960/168"⟩, ⟨97, "DU/2015/87"⟩, ⟨97, "DU/1966/151"⟩, ⟨104, "DU/1983/207"⟩, ⟨105, "DU/1991/350"⟩, ⟨135, "DU/1992/86"⟩, ⟨143, "DU/1994/627"⟩, ⟨144, "DU/1997/602"⟩, ⟨145, "DU/1997/926"⟩, ⟨152, "DU/1998/930"⟩, ⟨159, "DU/2001/44"⟩, ⟨160, "DU/2001/1371"⟩, ⟨162, "DU/2011/278"⟩, ⟨162, "DU/2014/29"⟩, ⟨162, "DU/2004/287"⟩, ⟨163, "DU/2004/535"⟩, ⟨164, "DU/2004/622"⟩, ⟨168, "DU/2006/1353"⟩, ⟨169, "DU/2007/1033"⟩, ⟨170, "DU/2014/1199"⟩, ⟨170, "DU/2008/1505"⟩, ⟨173, "DU/2009/11"⟩, ⟨183, "DU/2009/1540"⟩, ⟨184, "DU/2012/362"⟩, ⟨185, "DU/2013/1289"⟩, ⟨203, "DU/2014/1822"⟩, ⟨208, "DU/2014/1822"⟩, ⟨224, "DU/2014/1662"⟩, ⟨224, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1404"⟩, ⟨0, "DU/2009/1323"⟩, ⟨84, "DU/2004/1267"⟩, ⟨96, "DU/2013/267"⟩, ⟨97, "DU/2014/1619"⟩, ⟨104, "DU/2015/86"⟩, ⟨105, "DU/2012/361"⟩, ⟨134, "DU/2011/214"⟩, ⟨134, "DU/1991/442"⟩, ⟨135, "DU/2014/851"⟩, ⟨143, "DU/2012/931"⟩, ⟨144, "DU/2012/1137"⟩, ⟨145, "DU/2012/749"⟩, ⟨159, "DU/2014/669"⟩, ⟨160, "DU/2013/1414"⟩, ⟨161, "DU/2014/621"⟩, ⟨161, "DU/2004/94"⟩, ⟨162, "DU/2010/744"⟩, ⟨163, "DU/2011/1054"⟩, ⟨164, "DU/2013/727"⟩, ⟨168, "DU/2014/511"⟩, ⟨170, "DU/2014/1111"⟩, ⟨173, "DU/2014/752"⟩, ⟨184, "DU/2014/1215"⟩, ⟨224, "DU/2014/1502"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_211

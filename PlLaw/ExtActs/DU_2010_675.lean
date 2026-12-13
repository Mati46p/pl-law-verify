import PlLaw.Ext

/-! DU/2010/675: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_675
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1266" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2571" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/2019" => .uchylony
  | "DU/2005/2027" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2006/1118" => .uchylony
  | "DU/2006/625" => .uchylony
  | "DU/2006/858" => .uchylony
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/115" => .uchylony
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/94" => .uchylony
  | "DU/2008/1194" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/101" => .uchylony
  | "DU/2009/1220" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1281" => .obowiazujacy
  | "DU/2009/1664" => .obowiazujacy
  | "DU/2009/1778" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2009/97" => .obowiazujacy
  | "DU/2010/133" => .uchylony
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/278" => .uchylony
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2010/651" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2009/1241"⟩, ⟨12, "DU/2009/1778"⟩, ⟨12, "DU/2009/100"⟩, ⟨13, "DU/2007/1033"⟩, ⟨13, "DU/2009/97"⟩, ⟨13, "DU/1997/348"⟩, ⟨13, "DU/2001/747"⟩, ⟨26, "DU/2009/1240"⟩, ⟨26, "DU/2010/146"⟩, ⟨26, "DU/2010/620"⟩, ⟨67, "DU/2009/1240"⟩, ⟨84, "DU/2007/331"⟩, ⟨96, "DU/1997/348"⟩, ⟨136, "DU/2009/1240"⟩, ⟨165, "DU/1994/414"⟩, ⟨169, "DU/1964/93"⟩, ⟨178, "DU/1985/60"⟩, ⟨181, "DU/1997/741"⟩, ⟨186, "DU/1964/93"⟩, ⟨209, "DU/1964/93"⟩, ⟨217, "DU/1997/741"⟩, ⟨219, "DU/2003/717"⟩, ⟨220, "DU/2003/717"⟩, ⟨225, "DU/2003/717"⟩, ⟨226, "DU/1997/741"⟩, ⟨232, "DU/1960/168"⟩, ⟨245, "DU/1997/741"⟩, ⟨247, "DU/2008/1227"⟩, ⟨259, "DU/2003/1568"⟩, ⟨260, "DU/2003/789"⟩, ⟨261, "DU/2003/717"⟩, ⟨276, "DU/1997/741"⟩, ⟨279, "DU/1997/741"⟩, ⟨297, "DU/1997/741"⟩, ⟨309, "DU/1995/78"⟩, ⟨313, "DU/1997/741"⟩, ⟨321, "DU/1964/296"⟩, ⟨324, "DU/1960/168"⟩, ⟨325, "DU/1960/168"⟩, ⟨328, "DU/1994/414"⟩, ⟨332, "DU/1994/627"⟩, ⟨333, "DU/2008/1227"⟩, ⟨333, "DU/2009/620"⟩, ⟨333, "DU/2003/721"⟩, ⟨334, "DU/2003/789"⟩, ⟨335, "DU/2007/1219"⟩, ⟨336, "DU/2009/700"⟩, ⟨336, "DU/2010/358"⟩, ⟨337, "DU/2009/340"⟩, ⟨337, "DU/2009/1281"⟩, ⟨338, "DU/1997/741"⟩, ⟨341, "DU/1994/414"⟩, ⟨347, "DU/1997/741"⟩, ⟨350, "DU/2009/1241"⟩, ⟨350, "DU/2009/1664"⟩, ⟨350, "DU/2010/489"⟩, ⟨350, "DU/2004/880"⟩, ⟨356, "DU/1991/444"⟩, ⟨360, "DU/1985/60"⟩, ⟨374, "DU/1989/163"⟩, ⟨378, "DU/1990/95"⟩, ⟨379, "DU/1994/414"⟩, ⟨388, "DU/1997/43"⟩, ⟨389, "DU/1997/741"⟩, ⟨392, "DU/1998/576"⟩, ⟨396, "DU/1998/578"⟩, ⟨397, "DU/2003/717"⟩, ⟨417, "DU/1960/168"⟩, ⟨420, "DU/1960/168"⟩, ⟨431, "DU/2008/1227"⟩, ⟨445, "DU/2009/100"⟩, ⟨451, "DU/2009/1241"⟩, ⟨451, "DU/2009/1778"⟩, ⟨463, "DU/1990/95"⟩, ⟨481, "DU/2001/627"⟩, ⟨482, "DU/2008/1227"⟩, ⟨484, "DU/1994/627"⟩, ⟨488, "DU/1994/414"⟩, ⟨489, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2009/101"⟩, ⟨13, "DU/2006/625"⟩, ⟨13, "DU/2006/858"⟩, ⟨13, "DU/2010/278"⟩, ⟨15, "DU/2004/1800"⟩, ⟨23, "DU/2004/1800"⟩, ⟨45, "DU/2004/1800"⟩, ⟨62, "DU/2004/1800"⟩, ⟨67, "DU/2004/1800"⟩, ⟨69, "DU/2004/1800"⟩, ⟨71, "DU/2004/1800"⟩, ⟨72, "DU/2004/1800"⟩, ⟨77, "DU/2004/1800"⟩, ⟨83, "DU/2009/101"⟩, ⟨137, "DU/2004/1800"⟩, ⟨144, "DU/2004/1800"⟩, ⟨147, "DU/2004/1800"⟩, ⟨165, "DU/2006/1118"⟩, ⟨171, "DU/2004/1800"⟩, ⟨178, "DU/2007/115"⟩, ⟨181, "DU/2010/651"⟩, ⟨232, "DU/2000/1071"⟩, ⟨260, "DU/2007/94"⟩, ⟨306, "DU/2005/2019"⟩, ⟨306, "DU/2001/1229"⟩, ⟨308, "DU/2001/1229"⟩, ⟨309, "DU/2004/1266"⟩, ⟨332, "DU/2004/2571"⟩, ⟨333, "DU/2008/1194"⟩, ⟨335, "DU/2010/133"⟩, ⟨350, "DU/2009/1220"⟩, ⟨356, "DU/2005/435"⟩, ⟨360, "DU/2007/115"⟩, ⟨374, "DU/2005/2027"⟩, ⟨378, "DU/2001/1591"⟩, ⟨379, "DU/2006/1118"⟩, ⟨389, "DU/2010/651"⟩, ⟨392, "DU/2001/1590"⟩, ⟨396, "DU/2001/1592"⟩, ⟨412, "DU/2004/1800"⟩, ⟨417, "DU/2000/1071"⟩, ⟨451, "DU/2009/101"⟩, ⟨481, "DU/2008/150"⟩, ⟨495, "DU/2001/1229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_675

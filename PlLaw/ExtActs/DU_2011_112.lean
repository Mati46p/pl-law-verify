import PlLaw.Ext

/-! DU/2011/112: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_112
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/688" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2003/507" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/112"⟩, ⟨16, "DU/2011/654"⟩, ⟨17, "DU/2004/593"⟩, ⟨19, "DU/2010/1427"⟩, ⟨60, "DU/2006/1592"⟩, ⟨76, "DU/1995/439"⟩, ⟨94, "DU/2001/1198"⟩, ⟨133, "DU/2000/985"⟩, ⟨133, "DU/2003/507"⟩, ⟨133, "DU/1999/688"⟩, ⟨194, "DU/2010/1427"⟩, ⟨201, "DU/2010/1427"⟩, ⟨203, "DU/2010/1427"⟩, ⟨213, "DU/2005/565"⟩, ⟨220, "DU/2010/1427"⟩, ⟨223, "DU/2005/565"⟩, ⟨228, "DU/2005/565"⟩, ⟨250, "DU/2005/565"⟩, ⟨264, "DU/1990/95"⟩, ⟨300, "DU/2005/565"⟩, ⟨365, "DU/2010/1427"⟩, ⟨372, "DU/2005/565"⟩, ⟨374, "DU/2005/565"⟩, ⟨378, "DU/2005/565"⟩, ⟨409, "DU/1997/776"⟩, ⟨413, "DU/2011/13"⟩, ⟨422, "DU/1995/439"⟩, ⟨423, "DU/2011/13"⟩, ⟨424, "DU/2011/13"⟩, ⟨425, "DU/2003/1612"⟩, ⟨478, "DU/2005/565"⟩, ⟨479, "DU/2005/565"⟩, ⟨531, "DU/1997/776"⟩, ⟨545, "DU/1997/776"⟩, ⟨547, "DU/2008/1570"⟩, ⟨559, "DU/2005/565"⟩, ⟨582, "DU/2012/1529"⟩, ⟨610, "DU/2012/1529"⟩, ⟨611, "DU/2012/1529"⟩, ⟨635, "DU/2012/1529"⟩, ⟨636, "DU/2012/1529"⟩, ⟨640, "DU/1997/776"⟩, ⟨658, "DU/2005/565"⟩, ⟨882, "DU/2005/565"⟩, ⟨883, "DU/2005/565"⟩, ⟨966, "DU/1984/24"⟩, ⟨975, "DU/1984/24"⟩, ⟨977, "DU/1993/34"⟩, ⟨979, "DU/1984/24"⟩, ⟨1013, "DU/1993/34"⟩, ⟨1034, "DU/2009/1240"⟩, ⟨1046, "DU/1994/591"⟩, ⟨1067, "DU/1997/604"⟩, ⟨1094, "DU/1984/24"⟩, ⟨1121, "DU/1997/604"⟩, ⟨1139, "DU/2001/1198"⟩, ⟨1171, "DU/1997/604"⟩, ⟨1172, "DU/1997/604"⟩, ⟨1177, "DU/1997/604"⟩, ⟨1178, "DU/1997/604"⟩, ⟨1189, "DU/1966/151"⟩, ⟨1197, "DU/1997/604"⟩, ⟨1204, "DU/1997/604"⟩, ⟨1241, "DU/2002/1674"⟩, ⟨1307, "DU/2006/1592"⟩, ⟨1323, "DU/2003/873"⟩, ⟨1325, "DU/1997/604"⟩, ⟨1326, "DU/1997/604"⟩, ⟨1589, "DU/1982/214"⟩, ⟨1755, "DU/2006/1592"⟩, ⟨1788, "DU/2006/1592"⟩, ⟨1863, "DU/2012/1529"⟩, ⟨1875, "DU/2018/5"⟩, ⟨2121, "DU/2006/1592"⟩, ⟨2162, "DU/2006/1592"⟩, ⟨2198, "DU/2012/1529"⟩, ⟨2567, "DU/1989/104"⟩, ⟨2652, "DU/1995/439"⟩, ⟨2659, "DU/2002/1270"⟩, ⟨2686, "DU/2006/1592"⟩, ⟨2718, "DU/2006/1592"⟩, ⟨2904, "DU/2006/1592"⟩, ⟨2982, "DU/1990/95"⟩, ⟨2984, "DU/1990/95"⟩, ⟨2985, "DU/1990/95"⟩, ⟨3015, "DU/1984/24"⟩, ⟨3072, "DU/2011/112"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_112

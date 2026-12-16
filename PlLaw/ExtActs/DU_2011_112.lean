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
  | "DU/2011/113" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2023/497" => .obowiazujacy
  | "DU/2025/1792" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/112"⟩, ⟨16, "DU/2011/654"⟩, ⟨17, "DU/2004/593"⟩, ⟨19, "DU/2010/1427"⟩, ⟨60, "DU/2006/1592"⟩, ⟨76, "DU/1995/439"⟩, ⟨94, "DU/2001/1198"⟩, ⟨133, "DU/2000/985"⟩, ⟨133, "DU/2003/507"⟩, ⟨133, "DU/1999/688"⟩, ⟨194, "DU/2010/1427"⟩, ⟨201, "DU/2010/1427"⟩, ⟨203, "DU/2010/1427"⟩, ⟨213, "DU/2005/565"⟩, ⟨220, "DU/2010/1427"⟩, ⟨223, "DU/2005/565"⟩, ⟨228, "DU/2005/565"⟩, ⟨250, "DU/2005/565"⟩, ⟨265, "DU/1990/95"⟩, ⟨301, "DU/2005/565"⟩, ⟨369, "DU/2010/1427"⟩, ⟨377, "DU/2005/565"⟩, ⟨379, "DU/2005/565"⟩, ⟨383, "DU/2005/565"⟩, ⟨415, "DU/1997/776"⟩, ⟨420, "DU/2011/13"⟩, ⟨429, "DU/1995/439"⟩, ⟨430, "DU/2011/13"⟩, ⟨431, "DU/2011/13"⟩, ⟨432, "DU/2003/1612"⟩, ⟨485, "DU/2005/565"⟩, ⟨486, "DU/2005/565"⟩, ⟨538, "DU/1997/776"⟩, ⟨552, "DU/1997/776"⟩, ⟨554, "DU/2008/1570"⟩, ⟨566, "DU/2005/565"⟩, ⟨589, "DU/2012/1529"⟩, ⟨617, "DU/2012/1529"⟩, ⟨618, "DU/2012/1529"⟩, ⟨644, "DU/2012/1529"⟩, ⟨645, "DU/2012/1529"⟩, ⟨649, "DU/1997/776"⟩, ⟨667, "DU/2005/565"⟩, ⟨891, "DU/2005/565"⟩, ⟨892, "DU/2005/565"⟩, ⟨1001, "DU/2005/565"⟩, ⟨1020, "DU/2005/565"⟩, ⟨1058, "DU/1984/24"⟩, ⟨1067, "DU/1984/24"⟩, ⟨1069, "DU/1993/34"⟩, ⟨1071, "DU/1984/24"⟩, ⟨1106, "DU/1993/34"⟩, ⟨1126, "DU/2009/1240"⟩, ⟨1138, "DU/1994/591"⟩, ⟨1159, "DU/1997/604"⟩, ⟨1187, "DU/1984/24"⟩, ⟨1215, "DU/1997/604"⟩, ⟨1234, "DU/2001/1198"⟩, ⟨1267, "DU/1997/604"⟩, ⟨1268, "DU/1997/604"⟩, ⟨1273, "DU/1997/604"⟩, ⟨1274, "DU/1997/604"⟩, ⟨1285, "DU/1966/151"⟩, ⟨1293, "DU/1997/604"⟩, ⟨1300, "DU/1997/604"⟩, ⟨1338, "DU/2002/1674"⟩, ⟨1405, "DU/2006/1592"⟩, ⟨1421, "DU/2003/873"⟩, ⟨1423, "DU/1997/604"⟩, ⟨1424, "DU/1997/604"⟩, ⟨1694, "DU/1982/214"⟩, ⟨1859, "DU/2006/1592"⟩, ⟨1891, "DU/2006/1592"⟩, ⟨1966, "DU/2012/1529"⟩, ⟨1978, "DU/2018/5"⟩, ⟨2223, "DU/2006/1592"⟩, ⟨2261, "DU/2006/1592"⟩, ⟨2297, "DU/2012/1529"⟩, ⟨2667, "DU/1989/104"⟩, ⟨2759, "DU/2002/1270"⟩, ⟨2786, "DU/2006/1592"⟩, ⟨2818, "DU/2006/1592"⟩, ⟨3006, "DU/2006/1592"⟩, ⟨3085, "DU/1990/95"⟩, ⟨3087, "DU/1990/95"⟩, ⟨3088, "DU/1990/95"⟩, ⟨3120, "DU/1984/24"⟩, ⟨3203, "DU/2011/112"⟩, ⟨3206, "DU/2025/1792"⟩, ⟨3207, "DU/2026/178"⟩, ⟨3223, "DU/2023/497"⟩, ⟨3240, "DU/2011/113"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_112

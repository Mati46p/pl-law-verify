import PlLaw.Ext

/-! DU/2004/880: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_880
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2026/1556" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2001/627"⟩, ⟨31, "DU/2019/1696"⟩, ⟨48, "DU/2021/1718"⟩, ⟨49, "DU/2021/1718"⟩, ⟨54, "DU/1991/131"⟩, ⟨55, "DU/2003/717"⟩, ⟨56, "DU/2003/1568"⟩, ⟨85, "DU/2017/1566"⟩, ⟨98, "DU/2003/717"⟩, ⟨107, "DU/1991/444"⟩, ⟨125, "DU/1997/741"⟩, ⟨126, "DU/1997/741"⟩, ⟨133, "DU/2009/1240"⟩, ⟨140, "DU/2018/646"⟩, ⟨144, "DU/1974/141"⟩, ⟨166, "DU/1991/444"⟩, ⟨168, "DU/2021/1718"⟩, ⟨212, "DU/1991/444"⟩, ⟨237, "DU/1991/131"⟩, ⟨253, "DU/1991/444"⟩, ⟨254, "DU/1991/444"⟩, ⟨297, "DU/2016/2259"⟩, ⟨329, "DU/2014/1863"⟩, ⟨330, "DU/2026/1556"⟩, ⟨348, "DU/1991/444"⟩, ⟨373, "DU/1997/776"⟩, ⟨390, "DU/1964/93"⟩, ⟨396, "DU/2001/627"⟩, ⟨402, "DU/2001/627"⟩, ⟨403, "DU/1960/168"⟩, ⟨405, "DU/2008/1227"⟩, ⟨406, "DU/1994/414"⟩, ⟨417, "DU/1960/168"⟩, ⟨418, "DU/2008/1227"⟩, ⟨425, "DU/1960/168"⟩, ⟨427, "DU/2003/717"⟩, ⟨436, "DU/2008/1227"⟩, ⟨444, "DU/2017/1566"⟩, ⟨466, "DU/2003/717"⟩, ⟨479, "DU/2008/1227"⟩, ⟨488, "DU/1960/168"⟩, ⟨499, "DU/2003/717"⟩, ⟨519, "DU/2003/717"⟩, ⟨547, "DU/1960/168"⟩, ⟨549, "DU/2003/717"⟩, ⟨556, "DU/2003/717"⟩, ⟨559, "DU/2008/1227"⟩, ⟨562, "DU/1960/168"⟩, ⟨568, "DU/2008/1227"⟩, ⟨576, "DU/2017/1566"⟩, ⟨622, "DU/2008/1227"⟩, ⟨653, "DU/2008/1227"⟩, ⟨667, "DU/2008/1227"⟩, ⟨721, "DU/2008/1227"⟩, ⟨742, "DU/2008/1227"⟩, ⟨750, "DU/1994/414"⟩, ⟨751, "DU/2007/493"⟩, ⟨757, "DU/2007/493"⟩, ⟨766, "DU/2001/627"⟩, ⟨786, "DU/1960/168"⟩, ⟨807, "DU/2008/1227"⟩, ⟨917, "DU/1991/444"⟩, ⟨919, "DU/1991/444"⟩, ⟨977, "DU/2019/1214"⟩, ⟨989, "DU/2005/565"⟩, ⟨1027, "DU/1985/91"⟩, ⟨1075, "DU/2008/1227"⟩, ⟨1105, "DU/1960/168"⟩, ⟨1108, "DU/2022/2375"⟩, ⟨1322, "DU/2021/1718"⟩, ⟨1323, "DU/1997/553"⟩, ⟨1323, "DU/1997/724"⟩, ⟨1323, "DU/2021/1718"⟩, ⟨1338, "DU/2021/1718"⟩, ⟨1344, "DU/2021/1718"⟩, ⟨1345, "DU/1997/553"⟩, ⟨1358, "DU/2021/1718"⟩, ⟨1359, "DU/1997/553"⟩, ⟨1396, "DU/1997/724"⟩, ⟨1424, "DU/2003/1568"⟩, ⟨1429, "DU/1964/93"⟩, ⟨1433, "DU/1994/388"⟩, ⟨1437, "DU/2003/1568"⟩, ⟨1446, "DU/1960/168"⟩, ⟨1449, "DU/1964/93"⟩, ⟨1450, "DU/1964/93"⟩, ⟨1458, "DU/1994/414"⟩, ⟨1460, "DU/2001/627"⟩, ⟨1462, "DU/2008/1227"⟩, ⟨1467, "DU/2005/565"⟩, ⟨1509, "DU/1964/93"⟩, ⟨1511, "DU/1997/741"⟩, ⟨1522, "DU/1991/444"⟩, ⟨1533, "DU/1964/93"⟩, ⟨1554, "DU/2012/1529"⟩, ⟨1554, "DU/1960/168"⟩, ⟨1567, "DU/1994/414"⟩, ⟨1570, "DU/2001/627"⟩, ⟨1602, "DU/1964/93"⟩, ⟨1645, "DU/2003/1568"⟩, ⟨1651, "DU/1964/93"⟩, ⟨1711, "DU/2002/1204"⟩, ⟨1721, "DU/1974/141"⟩, ⟨1779, "DU/1974/141"⟩, ⟨1875, "DU/2001/24"⟩, ⟨1876, "DU/2001/24"⟩, ⟨1939, "DU/2018/646"⟩, ⟨1940, "DU/2013/628"⟩, ⟨1945, "DU/1999/549"⟩, ⟨1947, "DU/1999/549"⟩, ⟨1951, "DU/2013/628"⟩, ⟨1961, "DU/2013/628"⟩, ⟨1964, "DU/2008/1227"⟩, ⟨1993, "DU/1985/91"⟩, ⟨1994, "DU/2017/1566"⟩, ⟨2000, "DU/2017/1566"⟩, ⟨2004, "DU/2005/565"⟩, ⟨2013, "DU/1985/91"⟩, ⟨2015, "DU/1985/91"⟩, ⟨2017, "DU/2008/1227"⟩, ⟨2030, "DU/2017/1566"⟩, ⟨2034, "DU/2005/565"⟩, ⟨2042, "DU/2008/1227"⟩, ⟨2043, "DU/1960/168"⟩, ⟨2044, "DU/1960/168"⟩, ⟨2046, "DU/1960/168"⟩, ⟨2053, "DU/2017/1566"⟩, ⟨2078, "DU/1995/713"⟩, ⟨2078, "DU/2021/1718"⟩, ⟨2137, "DU/1964/93"⟩, ⟨2141, "DU/1995/713"⟩, ⟨2265, "DU/2003/844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2254, "DU/1998/1014"⟩, ⟨2266, "DU/1991/492"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_880

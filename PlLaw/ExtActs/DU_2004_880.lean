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
  | "DU/2004/880" => .obowiazujacy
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
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2024/1940" => .obowiazujacy
  | "DU/2025/1673" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2001/627"⟩, ⟨31, "DU/2019/1696"⟩, ⟨47, "DU/2021/1718"⟩, ⟨48, "DU/2021/1718"⟩, ⟨53, "DU/1991/131"⟩, ⟨54, "DU/2003/717"⟩, ⟨55, "DU/2003/1568"⟩, ⟨84, "DU/2017/1566"⟩, ⟨97, "DU/2003/717"⟩, ⟨106, "DU/1991/444"⟩, ⟨124, "DU/1997/741"⟩, ⟨125, "DU/1997/741"⟩, ⟨132, "DU/2009/1240"⟩, ⟨139, "DU/2018/646"⟩, ⟨143, "DU/1974/141"⟩, ⟨165, "DU/1991/444"⟩, ⟨167, "DU/2021/1718"⟩, ⟨211, "DU/1991/444"⟩, ⟨236, "DU/1991/131"⟩, ⟨252, "DU/1991/444"⟩, ⟨253, "DU/1991/444"⟩, ⟨296, "DU/2016/2259"⟩, ⟨329, "DU/2014/1863"⟩, ⟨347, "DU/1991/444"⟩, ⟨372, "DU/1997/776"⟩, ⟨389, "DU/1964/93"⟩, ⟨396, "DU/2001/627"⟩, ⟨403, "DU/2001/627"⟩, ⟨404, "DU/1960/168"⟩, ⟨406, "DU/2008/1227"⟩, ⟨407, "DU/1994/414"⟩, ⟨418, "DU/1960/168"⟩, ⟨419, "DU/2008/1227"⟩, ⟨426, "DU/1960/168"⟩, ⟨428, "DU/2003/717"⟩, ⟨437, "DU/2008/1227"⟩, ⟨445, "DU/2017/1566"⟩, ⟨468, "DU/2003/717"⟩, ⟨481, "DU/2008/1227"⟩, ⟨490, "DU/1960/168"⟩, ⟨501, "DU/2003/717"⟩, ⟨521, "DU/2003/717"⟩, ⟨551, "DU/1960/168"⟩, ⟨553, "DU/2003/717"⟩, ⟨560, "DU/2003/717"⟩, ⟨563, "DU/2008/1227"⟩, ⟨566, "DU/1960/168"⟩, ⟨572, "DU/2008/1227"⟩, ⟨580, "DU/2017/1566"⟩, ⟨627, "DU/2008/1227"⟩, ⟨658, "DU/2008/1227"⟩, ⟨673, "DU/2008/1227"⟩, ⟨749, "DU/2008/1227"⟩, ⟨757, "DU/1994/414"⟩, ⟨758, "DU/2007/493"⟩, ⟨764, "DU/2007/493"⟩, ⟨773, "DU/2001/627"⟩, ⟨793, "DU/1960/168"⟩, ⟨814, "DU/2008/1227"⟩, ⟨927, "DU/1991/444"⟩, ⟨929, "DU/1991/444"⟩, ⟨997, "DU/2005/565"⟩, ⟨1035, "DU/1985/91"⟩, ⟨1083, "DU/2008/1227"⟩, ⟨1113, "DU/1960/168"⟩, ⟨1116, "DU/2022/2375"⟩, ⟨1330, "DU/2021/1718"⟩, ⟨1331, "DU/1997/553"⟩, ⟨1331, "DU/1997/724"⟩, ⟨1331, "DU/2021/1718"⟩, ⟨1346, "DU/2021/1718"⟩, ⟨1352, "DU/2021/1718"⟩, ⟨1353, "DU/1997/553"⟩, ⟨1366, "DU/2021/1718"⟩, ⟨1367, "DU/1997/553"⟩, ⟨1405, "DU/1997/724"⟩, ⟨1433, "DU/2003/1568"⟩, ⟨1438, "DU/1964/93"⟩, ⟨1442, "DU/1994/388"⟩, ⟨1445, "DU/2003/1568"⟩, ⟨1454, "DU/1960/168"⟩, ⟨1457, "DU/1964/93"⟩, ⟨1458, "DU/1964/93"⟩, ⟨1466, "DU/1994/414"⟩, ⟨1468, "DU/2001/627"⟩, ⟨1471, "DU/2008/1227"⟩, ⟨1476, "DU/2005/565"⟩, ⟨1518, "DU/1964/93"⟩, ⟨1520, "DU/1997/741"⟩, ⟨1531, "DU/1991/444"⟩, ⟨1542, "DU/1964/93"⟩, ⟨1563, "DU/2012/1529"⟩, ⟨1563, "DU/1960/168"⟩, ⟨1576, "DU/1994/414"⟩, ⟨1579, "DU/2001/627"⟩, ⟨1611, "DU/1964/93"⟩, ⟨1654, "DU/2003/1568"⟩, ⟨1660, "DU/1964/93"⟩, ⟨1719, "DU/2002/1204"⟩, ⟨1729, "DU/1974/141"⟩, ⟨1783, "DU/1974/141"⟩, ⟨1880, "DU/2001/24"⟩, ⟨1881, "DU/2001/24"⟩, ⟨1944, "DU/2018/646"⟩, ⟨1945, "DU/2013/628"⟩, ⟨1950, "DU/1999/549"⟩, ⟨1952, "DU/1999/549"⟩, ⟨1956, "DU/2013/628"⟩, ⟨1965, "DU/2013/628"⟩, ⟨1968, "DU/2008/1227"⟩, ⟨1998, "DU/1985/91"⟩, ⟨1999, "DU/2017/1566"⟩, ⟨2005, "DU/2017/1566"⟩, ⟨2009, "DU/2005/565"⟩, ⟨2018, "DU/1985/91"⟩, ⟨2020, "DU/1985/91"⟩, ⟨2022, "DU/2008/1227"⟩, ⟨2035, "DU/2017/1566"⟩, ⟨2039, "DU/2005/565"⟩, ⟨2047, "DU/2008/1227"⟩, ⟨2048, "DU/1960/168"⟩, ⟨2049, "DU/1960/168"⟩, ⟨2051, "DU/1960/168"⟩, ⟨2058, "DU/2017/1566"⟩, ⟨2083, "DU/1995/713"⟩, ⟨2083, "DU/2021/1718"⟩, ⟨2136, "DU/1964/93"⟩, ⟨2140, "DU/1995/713"⟩, ⟨2253, "DU/2003/844"⟩, ⟨2255, "DU/2004/880"⟩, ⟨2278, "DU/2025/884"⟩, ⟨2278, "DU/2024/1940"⟩, ⟨2278, "DU/2025/1673"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2242, "DU/1998/1014"⟩, ⟨2254, "DU/1991/492"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_880

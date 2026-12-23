import PlLaw.Ext

/-! DU/2015/978: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_978
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1320" => .uchylony
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/1964/93"⟩, ⟨33, "DU/2005/1538"⟩, ⟨37, "DU/2005/1538"⟩, ⟨41, "DU/2005/1538"⟩, ⟨51, "DU/2003/535"⟩, ⟨141, "DU/2007/850"⟩, ⟨204, "DU/1964/296"⟩, ⟨214, "DU/1994/591"⟩, ⟨218, "DU/1964/296"⟩, ⟨219, "DU/1964/296"⟩, ⟨255, "DU/2016/2259"⟩, ⟨333, "DU/2016/2259"⟩, ⟨334, "DU/2022/655"⟩, ⟨347, "DU/2005/1539"⟩, ⟨348, "DU/2005/1539"⟩, ⟨409, "DU/1964/296"⟩, ⟨449, "DU/2004/871"⟩, ⟨449, "DU/2001/1351"⟩, ⟨451, "DU/1964/93"⟩, ⟨457, "DU/2005/1398"⟩, ⟨460, "DU/1964/296"⟩, ⟨465, "DU/1964/59"⟩, ⟨468, "DU/1964/93"⟩, ⟨476, "DU/1991/350"⟩, ⟨476, "DU/1992/86"⟩, ⟨490, "DU/1991/350"⟩, ⟨546, "DU/1964/296"⟩, ⟨580, "DU/1964/296"⟩, ⟨596, "DU/2012/1529"⟩, ⟨596, "DU/2018/771"⟩, ⟨596, "DU/1964/296"⟩, ⟨611, "DU/1964/93"⟩, ⟨737, "DU/1964/296"⟩, ⟨785, "DU/1994/591"⟩, ⟨799, "DU/1995/439"⟩, ⟨824, "DU/1994/591"⟩, ⟨928, "DU/2005/1538"⟩, ⟨996, "DU/2000/1037"⟩, ⟨1111, "DU/1964/296"⟩, ⟨1120, "DU/1964/296"⟩, ⟨1121, "DU/2010/1228"⟩, ⟨1134, "DU/1964/296"⟩, ⟨1178, "DU/1964/296"⟩, ⟨1209, "DU/2012/1529"⟩, ⟨1233, "DU/2004/1291"⟩, ⟨1281, "DU/1964/296"⟩, ⟨1338, "DU/2001/1351"⟩, ⟨1376, "DU/2005/1539"⟩, ⟨1377, "DU/2024/1221"⟩, ⟨1401, "DU/2004/1546"⟩, ⟨1405, "DU/2001/1351"⟩, ⟨1409, "DU/2001/1351"⟩, ⟨1413, "DU/2005/1538"⟩, ⟨1426, "DU/2005/1538"⟩, ⟨1429, "DU/2004/871"⟩, ⟨1432, "DU/2004/871"⟩, ⟨1456, "DU/1964/296"⟩, ⟨1473, "DU/2004/1291"⟩, ⟨1494, "DU/1964/296"⟩, ⟨1541, "DU/1964/93"⟩, ⟨1568, "DU/1964/296"⟩, ⟨1633, "DU/1964/93"⟩, ⟨1642, "DU/1964/93"⟩, ⟨1645, "DU/2004/871"⟩, ⟨1650, "DU/1964/296"⟩, ⟨1730, "DU/1983/173"⟩, ⟨1730, "DU/1964/296"⟩, ⟨1750, "DU/1964/296"⟩, ⟨1764, "DU/2021/1177"⟩, ⟨1766, "DU/2021/1177"⟩, ⟨1767, "DU/2021/1177"⟩, ⟨1768, "DU/2021/1177"⟩, ⟨1802, "DU/2021/1177"⟩, ⟨1802, "DU/1982/147"⟩, ⟨1809, "DU/2015/238"⟩, ⟨1823, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨256, "DU/2001/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_978

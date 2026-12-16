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
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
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
  | "DU/2025/1085" => .obowiazujacy
  | "DU/2025/1170" => .obowiazujacy
  | "DU/2025/1172" => .obowiazujacy
  | "DU/2026/176" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/1964/93"⟩, ⟨33, "DU/2005/1538"⟩, ⟨37, "DU/2005/1538"⟩, ⟨41, "DU/2005/1538"⟩, ⟨51, "DU/2003/535"⟩, ⟨138, "DU/2007/850"⟩, ⟨202, "DU/1964/296"⟩, ⟨212, "DU/1994/591"⟩, ⟨216, "DU/1964/296"⟩, ⟨217, "DU/1964/296"⟩, ⟨252, "DU/2016/2259"⟩, ⟨331, "DU/2016/2259"⟩, ⟨332, "DU/2022/655"⟩, ⟨346, "DU/2005/1539"⟩, ⟨347, "DU/2005/1539"⟩, ⟨409, "DU/1964/296"⟩, ⟨449, "DU/2004/871"⟩, ⟨449, "DU/2001/1351"⟩, ⟨451, "DU/1964/93"⟩, ⟨457, "DU/2005/1398"⟩, ⟨460, "DU/1964/296"⟩, ⟨465, "DU/1964/59"⟩, ⟨468, "DU/1964/93"⟩, ⟨476, "DU/1991/350"⟩, ⟨476, "DU/1992/86"⟩, ⟨490, "DU/1991/350"⟩, ⟨545, "DU/1964/296"⟩, ⟨579, "DU/1964/296"⟩, ⟨595, "DU/2012/1529"⟩, ⟨595, "DU/2018/771"⟩, ⟨595, "DU/1964/296"⟩, ⟨610, "DU/1964/93"⟩, ⟨733, "DU/1964/296"⟩, ⟨795, "DU/1995/439"⟩, ⟨820, "DU/1994/591"⟩, ⟨922, "DU/2005/1538"⟩, ⟨980, "DU/2000/1037"⟩, ⟨1093, "DU/1964/296"⟩, ⟨1102, "DU/1964/296"⟩, ⟨1103, "DU/2010/1228"⟩, ⟨1116, "DU/1964/296"⟩, ⟨1160, "DU/1964/296"⟩, ⟨1188, "DU/2012/1529"⟩, ⟨1212, "DU/2004/1291"⟩, ⟨1261, "DU/1964/296"⟩, ⟨1319, "DU/2001/1351"⟩, ⟨1357, "DU/2005/1539"⟩, ⟨1358, "DU/2024/1221"⟩, ⟨1382, "DU/2004/1546"⟩, ⟨1386, "DU/2001/1351"⟩, ⟨1391, "DU/2001/1351"⟩, ⟨1395, "DU/2005/1538"⟩, ⟨1409, "DU/2005/1538"⟩, ⟨1412, "DU/2004/871"⟩, ⟨1415, "DU/2004/871"⟩, ⟨1440, "DU/1964/296"⟩, ⟨1457, "DU/2004/1291"⟩, ⟨1479, "DU/1964/296"⟩, ⟨1522, "DU/1964/93"⟩, ⟨1549, "DU/1964/296"⟩, ⟨1615, "DU/1964/93"⟩, ⟨1624, "DU/1964/93"⟩, ⟨1627, "DU/2004/871"⟩, ⟨1632, "DU/1964/296"⟩, ⟨1710, "DU/1983/173"⟩, ⟨1710, "DU/1964/296"⟩, ⟨1730, "DU/1964/296"⟩, ⟨1744, "DU/2021/1177"⟩, ⟨1746, "DU/2021/1177"⟩, ⟨1747, "DU/2021/1177"⟩, ⟨1748, "DU/2021/1177"⟩, ⟨1782, "DU/2021/1177"⟩, ⟨1782, "DU/1982/147"⟩, ⟨1789, "DU/2015/238"⟩, ⟨1803, "DU/2005/1539"⟩, ⟨1825, "DU/2025/1085"⟩, ⟨1827, "DU/2025/1085"⟩, ⟨1833, "DU/2025/1170"⟩, ⟨1838, "DU/2022/655"⟩, ⟨1854, "DU/2026/176"⟩, ⟨1873, "DU/2025/1172"⟩, ⟨1894, "DU/2003/535"⟩, ⟨1896, "DU/1997/926"⟩, ⟨1897, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨253, "DU/2001/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_978

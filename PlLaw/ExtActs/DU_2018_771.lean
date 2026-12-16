import PlLaw.Ext

/-! DU/2018/771: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_771
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/539" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2025/1172" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1964/296"⟩, ⟨23, "DU/1964/296"⟩, ⟨27, "DU/1964/296"⟩, ⟨31, "DU/1964/296"⟩, ⟨33, "DU/1964/296"⟩, ⟨37, "DU/1964/296"⟩, ⟨38, "DU/1964/296"⟩, ⟨68, "DU/1964/296"⟩, ⟨71, "DU/1964/296"⟩, ⟨91, "DU/1964/296"⟩, ⟨93, "DU/1964/296"⟩, ⟨119, "DU/1982/124"⟩, ⟨119, "DU/1982/145"⟩, ⟨141, "DU/2006/1592"⟩, ⟨166, "DU/1997/555"⟩, ⟨169, "DU/1997/555"⟩, ⟨227, "DU/1998/887"⟩, ⟨246, "DU/1964/296"⟩, ⟨255, "DU/2005/1538"⟩, ⟨264, "DU/2010/1228"⟩, ⟨272, "DU/1991/350"⟩, ⟨272, "DU/1998/887"⟩, ⟨272, "DU/2004/2135"⟩, ⟨290, "DU/2001/1070"⟩, ⟨305, "DU/1974/141"⟩, ⟨314, "DU/1974/141"⟩, ⟨443, "DU/2002/1679"⟩, ⟨446, "DU/1960/168"⟩, ⟨472, "DU/2019/2019"⟩, ⟨547, "DU/1960/168"⟩, ⟨618, "DU/1964/296"⟩, ⟨628, "DU/1997/555"⟩, ⟨680, "DU/2019/2019"⟩, ⟨722, "DU/1982/124"⟩, ⟨722, "DU/1982/145"⟩, ⟨743, "DU/1964/296"⟩, ⟨808, "DU/1960/168"⟩, ⟨866, "DU/1964/296"⟩, ⟨869, "DU/1964/296"⟩, ⟨871, "DU/1964/296"⟩, ⟨888, "DU/1997/555"⟩, ⟨922, "DU/2018/770"⟩, ⟨923, "DU/2009/1240"⟩, ⟨924, "DU/2018/770"⟩, ⟨927, "DU/1997/926"⟩, ⟨946, "DU/2018/770"⟩, ⟨948, "DU/2018/770"⟩, ⟨961, "DU/2018/770"⟩, ⟨1010, "DU/1983/173"⟩, ⟨1019, "DU/1964/296"⟩, ⟨1020, "DU/1964/296"⟩, ⟨1021, "DU/1964/296"⟩, ⟨1026, "DU/1964/296"⟩, ⟨1028, "DU/1964/296"⟩, ⟨1030, "DU/1964/296"⟩, ⟨1055, "DU/1964/296"⟩, ⟨1070, "DU/2001/1070"⟩, ⟨1070, "DU/2016/177"⟩, ⟨1091, "DU/1964/296"⟩, ⟨1092, "DU/1964/296"⟩, ⟨1097, "DU/1964/296"⟩, ⟨1108, "DU/1964/296"⟩, ⟨1135, "DU/1964/296"⟩, ⟨1392, "DU/2019/55"⟩, ⟨1393, "DU/2019/55"⟩, ⟨1403, "DU/1964/296"⟩, ⟨1405, "DU/1964/296"⟩, ⟨1410, "DU/1997/553"⟩, ⟨1411, "DU/1997/555"⟩, ⟨1549, "DU/2004/1843"⟩, ⟨1593, "DU/1964/296"⟩, ⟨1609, "DU/2015/1220"⟩, ⟨1639, "DU/2015/539"⟩, ⟨1667, "DU/2025/1018"⟩, ⟨1669, "DU/2026/26"⟩, ⟨1674, "DU/2025/1172"⟩, ⟨1690, "DU/2001/1070"⟩, ⟨1691, "DU/1964/296"⟩, ⟨1692, "DU/2010/1427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1664, "DU/1997/882"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_771

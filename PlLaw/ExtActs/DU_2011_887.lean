import PlLaw.Ext

/-! DU/2011/887: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_887
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2026/187" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2006/1043"⟩, ⟨39, "DU/2013/1650"⟩, ⟨79, "DU/1964/93"⟩, ⟨79, "DU/1964/296"⟩, ⟨91, "DU/2004/593"⟩, ⟨133, "DU/1997/555"⟩, ⟨136, "DU/2016/1860"⟩, ⟨142, "DU/2005/1493"⟩, ⟨167, "DU/1964/93"⟩, ⟨170, "DU/1997/555"⟩, ⟨176, "DU/2003/873"⟩, ⟨186, "DU/2004/593"⟩, ⟨248, "DU/2001/763"⟩, ⟨248, "DU/2026/187"⟩, ⟨336, "DU/2002/1270"⟩, ⟨483, "DU/2022/1700"⟩, ⟨488, "DU/2022/1700"⟩, ⟨587, "DU/2003/2255"⟩, ⟨589, "DU/2007/1378"⟩, ⟨594, "DU/2024/858"⟩, ⟨596, "DU/2024/858"⟩, ⟨616, "DU/2003/2255"⟩, ⟨620, "DU/2024/858"⟩, ⟨621, "DU/2024/858"⟩, ⟨629, "DU/2003/2255"⟩, ⟨633, "DU/2024/858"⟩, ⟨634, "DU/2024/858"⟩, ⟨642, "DU/2003/2255"⟩, ⟨646, "DU/2024/858"⟩, ⟨710, "DU/2017/2217"⟩, ⟨728, "DU/2002/1270"⟩, ⟨746, "DU/2002/1270"⟩, ⟨747, "DU/2002/1270"⟩, ⟨748, "DU/2017/2217"⟩, ⟨754, "DU/2005/1493"⟩, ⟨768, "DU/2022/1700"⟩, ⟨784, "DU/2022/1700"⟩, ⟨808, "DU/1964/93"⟩, ⟨825, "DU/2005/1493"⟩, ⟨837, "DU/2022/1700"⟩, ⟨839, "DU/2022/1700"⟩, ⟨854, "DU/1964/93"⟩, ⟨885, "DU/1964/93"⟩, ⟨944, "DU/1964/93"⟩, ⟨1000, "DU/1964/93"⟩, ⟨1015, "DU/2022/1700"⟩, ⟨1085, "DU/1964/59"⟩, ⟨1126, "DU/2003/873"⟩, ⟨1178, "DU/2001/763"⟩, ⟨1178, "DU/2026/187"⟩, ⟨1194, "DU/2008/1458"⟩, ⟨1228, "DU/2005/1493"⟩, ⟨1232, "DU/2022/1700"⟩, ⟨1406, "DU/2017/59"⟩, ⟨1440, "DU/2017/59"⟩, ⟨1470, "DU/1960/168"⟩, ⟨1492, "DU/2003/1176"⟩, ⟨1494, "DU/2003/1176"⟩, ⟨1507, "DU/2003/873"⟩, ⟨1535, "DU/2003/1176"⟩, ⟨1605, "DU/1964/296"⟩, ⟨1783, "DU/1964/59"⟩, ⟨1803, "DU/1964/59"⟩, ⟨1807, "DU/1964/59"⟩, ⟨1826, "DU/2002/1270"⟩, ⟨1838, "DU/2002/1270"⟩, ⟨1915, "DU/2003/1176"⟩, ⟨1971, "DU/2003/873"⟩, ⟨1976, "DU/2003/2255"⟩, ⟨1991, "DU/2016/195"⟩, ⟨1991, "DU/2003/1176"⟩, ⟨1991, "DU/2010/1427"⟩, ⟨1994, "DU/1960/168"⟩, ⟨2002, "DU/2002/1270"⟩, ⟨2008, "DU/2009/1240"⟩, ⟨2017, "DU/2003/873"⟩, ⟨2056, "DU/1960/168"⟩, ⟨2095, "DU/1998/578"⟩, ⟨2114, "DU/2009/1240"⟩, ⟨2117, "DU/2024/1572"⟩, ⟨2118, "DU/2009/1240"⟩, ⟨2144, "DU/2010/1228"⟩, ⟨2164, "DU/1960/168"⟩, ⟨2212, "DU/2009/1240"⟩, ⟨2270, "DU/1982/19"⟩, ⟨2271, "DU/2008/1458"⟩, ⟨2278, "DU/2004/593"⟩, ⟨2316, "DU/2026/187"⟩, ⟨2317, "DU/2024/858"⟩, ⟨2324, "DU/2026/203"⟩, ⟨2325, "DU/2015/1045"⟩, ⟨2333, "DU/1982/19"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2258, "DU/1982/228"⟩, ⟨2292, "DU/1982/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_887

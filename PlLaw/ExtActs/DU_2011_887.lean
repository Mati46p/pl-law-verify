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
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2006/1043"⟩, ⟨39, "DU/2013/1650"⟩, ⟨79, "DU/1964/93"⟩, ⟨79, "DU/1964/296"⟩, ⟨91, "DU/2004/593"⟩, ⟨133, "DU/1997/555"⟩, ⟨136, "DU/2016/1860"⟩, ⟨142, "DU/2005/1493"⟩, ⟨167, "DU/1964/93"⟩, ⟨170, "DU/1997/555"⟩, ⟨176, "DU/2003/873"⟩, ⟨186, "DU/2004/593"⟩, ⟨248, "DU/2001/763"⟩, ⟨336, "DU/2002/1270"⟩, ⟨483, "DU/2022/1700"⟩, ⟨488, "DU/2022/1700"⟩, ⟨587, "DU/2003/2255"⟩, ⟨589, "DU/2007/1378"⟩, ⟨594, "DU/2024/858"⟩, ⟨595, "DU/2024/858"⟩, ⟨596, "DU/2024/858"⟩, ⟨616, "DU/2003/2255"⟩, ⟨620, "DU/2024/858"⟩, ⟨621, "DU/2024/858"⟩, ⟨629, "DU/2003/2255"⟩, ⟨633, "DU/2024/858"⟩, ⟨634, "DU/2024/858"⟩, ⟨642, "DU/2003/2255"⟩, ⟨646, "DU/2024/858"⟩, ⟨710, "DU/2017/2217"⟩, ⟨729, "DU/2002/1270"⟩, ⟨747, "DU/2002/1270"⟩, ⟨748, "DU/2002/1270"⟩, ⟨749, "DU/2017/2217"⟩, ⟨755, "DU/2005/1493"⟩, ⟨769, "DU/2022/1700"⟩, ⟨785, "DU/2022/1700"⟩, ⟨809, "DU/1964/93"⟩, ⟨826, "DU/2005/1493"⟩, ⟨838, "DU/2022/1700"⟩, ⟨840, "DU/2022/1700"⟩, ⟨855, "DU/1964/93"⟩, ⟨886, "DU/1964/93"⟩, ⟨945, "DU/1964/93"⟩, ⟨1001, "DU/1964/93"⟩, ⟨1016, "DU/2022/1700"⟩, ⟨1084, "DU/1964/59"⟩, ⟨1125, "DU/2003/873"⟩, ⟨1177, "DU/2001/763"⟩, ⟨1193, "DU/2008/1458"⟩, ⟨1227, "DU/2005/1493"⟩, ⟨1231, "DU/2022/1700"⟩, ⟨1403, "DU/2017/59"⟩, ⟨1437, "DU/2017/59"⟩, ⟨1467, "DU/1960/168"⟩, ⟨1490, "DU/2003/1176"⟩, ⟨1491, "DU/2003/1176"⟩, ⟨1504, "DU/2003/873"⟩, ⟨1529, "DU/2003/1176"⟩, ⟨1599, "DU/1964/296"⟩, ⟨1777, "DU/1964/59"⟩, ⟨1796, "DU/1964/59"⟩, ⟨1800, "DU/1964/59"⟩, ⟨1819, "DU/2002/1270"⟩, ⟨1831, "DU/2002/1270"⟩, ⟨1908, "DU/2003/1176"⟩, ⟨1964, "DU/2003/873"⟩, ⟨1969, "DU/2003/2255"⟩, ⟨1984, "DU/2016/195"⟩, ⟨1985, "DU/2003/1176"⟩, ⟨1985, "DU/2010/1427"⟩, ⟨1985, "DU/2016/195"⟩, ⟨1988, "DU/1960/168"⟩, ⟨1996, "DU/2002/1270"⟩, ⟨2002, "DU/2009/1240"⟩, ⟨2011, "DU/2003/873"⟩, ⟨2048, "DU/1960/168"⟩, ⟨2087, "DU/1998/578"⟩, ⟨2106, "DU/2009/1240"⟩, ⟨2109, "DU/2024/1572"⟩, ⟨2110, "DU/2009/1240"⟩, ⟨2135, "DU/2010/1228"⟩, ⟨2154, "DU/1960/168"⟩, ⟨2226, "DU/2009/1240"⟩, ⟨2283, "DU/1982/19"⟩, ⟨2284, "DU/2008/1458"⟩, ⟨2291, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2271, "DU/1982/228"⟩, ⟨2305, "DU/1982/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_887

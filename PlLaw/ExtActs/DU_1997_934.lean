import PlLaw.Ext

/-! DU/1997/934: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_934
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2025/1069" => .obowiazujacy
  | "DU/2025/1216" => .obowiazujacy
  | "DU/2026/176" => .obowiazujacy
  | "DU/2026/644" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1998/1118"⟩, ⟨3, "DU/2008/1507"⟩, ⟨5, "DU/2004/1205"⟩, ⟨6, "DU/2018/2215"⟩, ⟨8, "DU/2018/2215"⟩, ⟨21, "DU/1994/591"⟩, ⟨26, "DU/2018/2215"⟩, ⟨29, "DU/2008/1507"⟩, ⟨32, "DU/2018/2215"⟩, ⟨33, "DU/1998/887"⟩, ⟨45, "DU/2015/1844"⟩, ⟨50, "DU/2021/1641"⟩, ⟨51, "DU/2004/1207"⟩, ⟨84, "DU/2018/2215"⟩, ⟨89, "DU/2018/2215"⟩, ⟨169, "DU/2004/1207"⟩, ⟨245, "DU/1960/168"⟩, ⟨263, "DU/2018/2215"⟩, ⟨331, "DU/2005/1538"⟩, ⟨356, "DU/2005/1538"⟩, ⟨373, "DU/2010/1700"⟩, ⟨376, "DU/1974/141"⟩, ⟨377, "DU/1964/93"⟩, ⟨388, "DU/2004/1546"⟩, ⟨404, "DU/2000/1037"⟩, ⟨447, "DU/2005/1538"⟩, ⟨450, "DU/2013/1289"⟩, ⟨450, "DU/2004/1207"⟩, ⟨452, "DU/2006/1119"⟩, ⟨466, "DU/2005/1539"⟩, ⟨481, "DU/2005/1538"⟩, ⟨549, "DU/2005/1538"⟩, ⟨559, "DU/2018/2215"⟩, ⟨569, "DU/2018/2215"⟩, ⟨570, "DU/2018/2215"⟩, ⟨670, "DU/2018/2215"⟩, ⟨672, "DU/2018/2215"⟩, ⟨703, "DU/2018/2215"⟩, ⟨706, "DU/2018/2215"⟩, ⟨722, "DU/2018/2215"⟩, ⟨757, "DU/1998/1118"⟩, ⟨771, "DU/2004/1207"⟩, ⟨771, "DU/2018/2215"⟩, ⟨773, "DU/2004/1207"⟩, ⟨773, "DU/2018/2215"⟩, ⟨777, "DU/2018/2215"⟩, ⟨789, "DU/1964/296"⟩, ⟨806, "DU/2004/1205"⟩, ⟨807, "DU/2018/2215"⟩, ⟨849, "DU/1998/1118"⟩, ⟨850, "DU/1982/19"⟩, ⟨851, "DU/1998/1118"⟩, ⟨855, "DU/1998/1118"⟩, ⟨856, "DU/1982/19"⟩, ⟨857, "DU/1998/1118"⟩, ⟨865, "DU/2018/2215"⟩, ⟨890, "DU/1996/561"⟩, ⟨959, "DU/2015/1844"⟩, ⟨964, "DU/2015/1844"⟩, ⟨971, "DU/1997/939"⟩, ⟨971, "DU/2005/1538"⟩, ⟨1040, "DU/1960/168"⟩, ⟨1046, "DU/2004/1207"⟩, ⟨1049, "DU/2004/1207"⟩, ⟨1053, "DU/2018/2215"⟩, ⟨1055, "DU/2018/2215"⟩, ⟨1061, "DU/1994/36"⟩, ⟨1062, "DU/1994/214"⟩, ⟨1063, "DU/1998/1118"⟩, ⟨1064, "DU/1991/24"⟩, ⟨1065, "DU/2001/1070"⟩, ⟨1073, "DU/1998/1118"⟩, ⟨1074, "DU/1982/19"⟩, ⟨1080, "DU/2018/2215"⟩, ⟨1082, "DU/2004/1205"⟩, ⟨1083, "DU/2018/2215"⟩, ⟨1086, "DU/2018/2215"⟩, ⟨1088, "DU/2018/2215"⟩, ⟨1092, "DU/2004/1207"⟩, ⟨1098, "DU/2004/1207"⟩, ⟨1099, "DU/2018/2215"⟩, ⟨1127, "DU/1998/887"⟩, ⟨1133, "DU/2018/2215"⟩, ⟨1148, "DU/2004/1205"⟩, ⟨1149, "DU/2018/2215"⟩, ⟨1152, "DU/2018/2215"⟩, ⟨1177, "DU/2018/2215"⟩, ⟨1178, "DU/2018/2215"⟩, ⟨1182, "DU/2018/2215"⟩, ⟨1214, "DU/2015/238"⟩, ⟨1232, "DU/2005/1538"⟩, ⟨1234, "DU/1994/627"⟩, ⟨1244, "DU/2005/1538"⟩, ⟨1246, "DU/2005/1538"⟩, ⟨1294, "DU/2004/1546"⟩, ⟨1297, "DU/2004/1546"⟩, ⟨1298, "DU/2004/1546"⟩, ⟨1299, "DU/2004/1546"⟩, ⟨1300, "DU/2004/1546"⟩, ⟨1301, "DU/2004/1546"⟩, ⟨1365, "DU/2005/1538"⟩, ⟨1539, "DU/2018/2215"⟩, ⟨1556, "DU/1998/887"⟩, ⟨1582, "DU/2004/1207"⟩, ⟨1596, "DU/2018/2215"⟩, ⟨1611, "DU/2018/2215"⟩, ⟨1736, "DU/2018/2215"⟩, ⟨1737, "DU/2018/2215"⟩, ⟨1794, "DU/2025/1216"⟩, ⟨1794, "DU/2026/644"⟩, ⟨1797, "DU/2025/1425"⟩, ⟨1801, "DU/2025/1069"⟩, ⟨1804, "DU/2026/176"⟩, ⟨1805, "DU/2002/253"⟩, ⟨1819, "DU/2005/1398"⟩, ⟨1820, "DU/2016/2260"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_934

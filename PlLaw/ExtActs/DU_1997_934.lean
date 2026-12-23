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
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1998/1118"⟩, ⟨3, "DU/2008/1507"⟩, ⟨5, "DU/2004/1205"⟩, ⟨6, "DU/2018/2215"⟩, ⟨8, "DU/2018/2215"⟩, ⟨21, "DU/1994/591"⟩, ⟨26, "DU/2018/2215"⟩, ⟨29, "DU/2008/1507"⟩, ⟨32, "DU/2018/2215"⟩, ⟨33, "DU/1998/887"⟩, ⟨45, "DU/2015/1844"⟩, ⟨51, "DU/2004/1207"⟩, ⟨85, "DU/2018/2215"⟩, ⟨91, "DU/2018/2215"⟩, ⟨172, "DU/2004/1207"⟩, ⟨248, "DU/1960/168"⟩, ⟨266, "DU/2018/2215"⟩, ⟨334, "DU/2005/1538"⟩, ⟨359, "DU/2005/1538"⟩, ⟨376, "DU/2010/1700"⟩, ⟨379, "DU/1974/141"⟩, ⟨380, "DU/1964/93"⟩, ⟨391, "DU/2004/1546"⟩, ⟨407, "DU/2000/1037"⟩, ⟨441, "DU/2005/1538"⟩, ⟨445, "DU/2013/1289"⟩, ⟨445, "DU/2004/1207"⟩, ⟨447, "DU/2006/1119"⟩, ⟨461, "DU/2005/1539"⟩, ⟨476, "DU/2005/1538"⟩, ⟨544, "DU/2005/1538"⟩, ⟨554, "DU/2018/2215"⟩, ⟨564, "DU/2018/2215"⟩, ⟨565, "DU/2018/2215"⟩, ⟨665, "DU/2018/2215"⟩, ⟨667, "DU/2018/2215"⟩, ⟨698, "DU/2018/2215"⟩, ⟨701, "DU/2018/2215"⟩, ⟨717, "DU/2018/2215"⟩, ⟨752, "DU/1998/1118"⟩, ⟨766, "DU/2004/1207"⟩, ⟨766, "DU/2018/2215"⟩, ⟨768, "DU/2004/1207"⟩, ⟨768, "DU/2018/2215"⟩, ⟨772, "DU/2018/2215"⟩, ⟨787, "DU/1964/296"⟩, ⟨804, "DU/2004/1205"⟩, ⟨805, "DU/2018/2215"⟩, ⟨847, "DU/1998/1118"⟩, ⟨848, "DU/1982/19"⟩, ⟨849, "DU/1998/1118"⟩, ⟨853, "DU/1998/1118"⟩, ⟨854, "DU/1982/19"⟩, ⟨855, "DU/1998/1118"⟩, ⟨862, "DU/2018/2215"⟩, ⟨887, "DU/1996/561"⟩, ⟨956, "DU/2015/1844"⟩, ⟨961, "DU/2015/1844"⟩, ⟨968, "DU/1997/939"⟩, ⟨968, "DU/2005/1538"⟩, ⟨1038, "DU/1960/168"⟩, ⟨1044, "DU/2004/1207"⟩, ⟨1047, "DU/2004/1207"⟩, ⟨1051, "DU/2018/2215"⟩, ⟨1053, "DU/2018/2215"⟩, ⟨1059, "DU/1994/36"⟩, ⟨1060, "DU/1994/214"⟩, ⟨1061, "DU/1998/1118"⟩, ⟨1062, "DU/1991/24"⟩, ⟨1063, "DU/2001/1070"⟩, ⟨1071, "DU/1998/1118"⟩, ⟨1072, "DU/1982/19"⟩, ⟨1078, "DU/2018/2215"⟩, ⟨1080, "DU/2004/1205"⟩, ⟨1081, "DU/2018/2215"⟩, ⟨1084, "DU/2018/2215"⟩, ⟨1086, "DU/2018/2215"⟩, ⟨1091, "DU/2004/1207"⟩, ⟨1097, "DU/2004/1207"⟩, ⟨1098, "DU/2018/2215"⟩, ⟨1127, "DU/1998/887"⟩, ⟨1133, "DU/2018/2215"⟩, ⟨1149, "DU/2004/1205"⟩, ⟨1150, "DU/2018/2215"⟩, ⟨1153, "DU/2018/2215"⟩, ⟨1180, "DU/2018/2215"⟩, ⟨1181, "DU/2018/2215"⟩, ⟨1185, "DU/2018/2215"⟩, ⟨1217, "DU/2015/238"⟩, ⟨1235, "DU/2005/1538"⟩, ⟨1237, "DU/1994/627"⟩, ⟨1247, "DU/2005/1538"⟩, ⟨1249, "DU/2005/1538"⟩, ⟨1297, "DU/2004/1546"⟩, ⟨1299, "DU/2004/1546"⟩, ⟨1300, "DU/2004/1546"⟩, ⟨1301, "DU/2004/1546"⟩, ⟨1302, "DU/2004/1546"⟩, ⟨1303, "DU/2004/1546"⟩, ⟨1354, "DU/2005/1538"⟩, ⟨1522, "DU/2018/2215"⟩, ⟨1538, "DU/1998/887"⟩, ⟨1558, "DU/2004/1207"⟩, ⟨1571, "DU/2018/2215"⟩, ⟨1586, "DU/2018/2215"⟩, ⟨1711, "DU/2018/2215"⟩, ⟨1712, "DU/2018/2215"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_934

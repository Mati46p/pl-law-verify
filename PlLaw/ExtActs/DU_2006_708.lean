import PlLaw.Ext

/-! DU/2006/708: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_708
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/255" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/361" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1997/553"⟩, ⟨17, "DU/1997/553"⟩, ⟨18, "DU/1997/553"⟩, ⟨18, "DU/2005/1538"⟩, ⟨19, "DU/1997/604"⟩, ⟨20, "DU/1999/930"⟩, ⟨21, "DU/2010/857"⟩, ⟨22, "DU/2011/696"⟩, ⟨25, "DU/1997/679"⟩, ⟨26, "DU/1990/255"⟩, ⟨29, "DU/1997/553"⟩, ⟨66, "DU/1998/1016"⟩, ⟨94, "DU/1997/555"⟩, ⟨94, "DU/1997/557"⟩, ⟨95, "DU/1997/555"⟩, ⟨116, "DU/1997/555"⟩, ⟨122, "DU/2013/628"⟩, ⟨157, "DU/1997/555"⟩, ⟨175, "DU/1997/555"⟩, ⟨183, "DU/2013/628"⟩, ⟨184, "DU/2013/628"⟩, ⟨185, "DU/2013/628"⟩, ⟨190, "DU/2002/1679"⟩, ⟨191, "DU/1997/553"⟩, ⟨214, "DU/1997/555"⟩, ⟨216, "DU/2018/646"⟩, ⟨219, "DU/1997/555"⟩, ⟨226, "DU/1997/555"⟩, ⟨227, "DU/1997/555"⟩, ⟨230, "DU/1997/555"⟩, ⟨232, "DU/1997/555"⟩, ⟨238, "DU/1997/555"⟩, ⟨242, "DU/2024/1221"⟩, ⟨243, "DU/2012/1529"⟩, ⟨244, "DU/2002/1204"⟩, ⟨268, "DU/2024/1221"⟩, ⟨279, "DU/1997/555"⟩, ⟨295, "DU/2019/125"⟩, ⟨328, "DU/2000/1099"⟩, ⟨331, "DU/2005/1538"⟩, ⟨350, "DU/1964/93"⟩, ⟨354, "DU/2019/53"⟩, ⟨373, "DU/1981/101"⟩, ⟨378, "DU/1993/34"⟩, ⟨379, "DU/1984/24"⟩, ⟨426, "DU/1997/679"⟩, ⟨478, "DU/1997/555"⟩, ⟨484, "DU/1997/555"⟩, ⟨527, "DU/1997/555"⟩, ⟨531, "DU/2018/646"⟩, ⟨532, "DU/2019/2019"⟩, ⟨533, "DU/1960/168"⟩, ⟨542, "DU/1998/1016"⟩, ⟨589, "DU/1974/141"⟩, ⟨594, "DU/1974/141"⟩, ⟨609, "DU/2014/616"⟩, ⟨613, "DU/1974/141"⟩, ⟨618, "DU/1974/141"⟩, ⟨672, "DU/1997/679"⟩, ⟨681, "DU/1997/679"⟩, ⟨713, "DU/1997/679"⟩, ⟨738, "DU/1998/887"⟩, ⟨741, "DU/1998/1118"⟩, ⟨748, "DU/1998/1118"⟩, ⟨750, "DU/1974/141"⟩, ⟨817, "DU/2002/361"⟩, ⟨850, "DU/2021/2333"⟩, ⟨937, "DU/2021/2333"⟩, ⟨938, "DU/2021/2333"⟩, ⟨939, "DU/2021/2333"⟩, ⟨944, "DU/2021/2333"⟩, ⟨945, "DU/2021/2333"⟩, ⟨949, "DU/2021/2333"⟩, ⟨950, "DU/2021/2333"⟩, ⟨951, "DU/2021/2333"⟩, ⟨959, "DU/1994/214"⟩, ⟨1004, "DU/1974/141"⟩, ⟨1005, "DU/1974/141"⟩, ⟨1007, "DU/1974/141"⟩, ⟨1008, "DU/1974/141"⟩, ⟨1009, "DU/1974/141"⟩, ⟨1011, "DU/1974/141"⟩, ⟨1012, "DU/1974/141"⟩, ⟨1013, "DU/2003/2255"⟩, ⟨1014, "DU/1974/141"⟩, ⟨1021, "DU/1999/636"⟩, ⟨1026, "DU/2011/235"⟩, ⟨1049, "DU/1999/636"⟩, ⟨1329, "DU/1997/555"⟩, ⟨1351, "DU/1997/555"⟩, ⟨1372, "DU/2002/676"⟩, ⟨1381, "DU/2002/676"⟩, ⟨1382, "DU/1990/179"⟩, ⟨1383, "DU/1990/462"⟩, ⟨1390, "DU/2025/179"⟩, ⟨1391, "DU/2024/1222"⟩, ⟨1394, "DU/2018/1000"⟩, ⟨1394, "DU/2019/125"⟩, ⟨1396, "DU/2024/1871"⟩, ⟨1398, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_708

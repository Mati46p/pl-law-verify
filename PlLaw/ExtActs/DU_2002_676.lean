import PlLaw.Ext

/-! DU/2002/676: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_676
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1997/679"⟩, ⟨18, "DU/1997/553"⟩, ⟨19, "DU/2007/590"⟩, ⟨22, "DU/2024/1221"⟩, ⟨50, "DU/2006/709"⟩, ⟨51, "DU/2006/709"⟩, ⟨60, "DU/2020/2320"⟩, ⟨135, "DU/1998/1016"⟩, ⟨181, "DU/1997/553"⟩, ⟨280, "DU/2013/628"⟩, ⟨284, "DU/2013/628"⟩, ⟨285, "DU/2013/628"⟩, ⟨287, "DU/2013/628"⟩, ⟨288, "DU/2013/628"⟩, ⟨292, "DU/2013/628"⟩, ⟨296, "DU/1999/930"⟩, ⟨322, "DU/2018/646"⟩, ⟨352, "DU/2024/1221"⟩, ⟨353, "DU/2012/1529"⟩, ⟨354, "DU/2002/1204"⟩, ⟨376, "DU/2024/1221"⟩, ⟨377, "DU/2024/1221"⟩, ⟨397, "DU/2007/590"⟩, ⟨412, "DU/2007/590"⟩, ⟨424, "DU/1964/93"⟩, ⟨472, "DU/2019/125"⟩, ⟨483, "DU/2000/1099"⟩, ⟨485, "DU/2005/1538"⟩, ⟨487, "DU/2011/1175"⟩, ⟨488, "DU/2004/1546"⟩, ⟨508, "DU/1964/93"⟩, ⟨512, "DU/2019/53"⟩, ⟨519, "DU/2019/53"⟩, ⟨539, "DU/1981/101"⟩, ⟨544, "DU/1993/34"⟩, ⟨545, "DU/1984/24"⟩, ⟨671, "DU/1974/141"⟩, ⟨687, "DU/2014/616"⟩, ⟨691, "DU/1974/141"⟩, ⟨696, "DU/1974/141"⟩, ⟨913, "DU/1997/679"⟩, ⟨935, "DU/2011/1203"⟩, ⟨997, "DU/1998/887"⟩, ⟨1000, "DU/1998/1118"⟩, ⟨1006, "DU/1974/141"⟩, ⟨1108, "DU/1960/168"⟩, ⟨1189, "DU/1964/93"⟩, ⟨1189, "DU/2001/733"⟩, ⟨1229, "DU/1997/553"⟩, ⟨1236, "DU/1997/776"⟩, ⟨1240, "DU/2001/733"⟩, ⟨1241, "DU/1966/151"⟩, ⟨1291, "DU/2021/2333"⟩, ⟨1342, "DU/1994/214"⟩, ⟨1371, "DU/2021/2333"⟩, ⟨1372, "DU/2021/2333"⟩, ⟨1373, "DU/2021/2333"⟩, ⟨1374, "DU/2021/2333"⟩, ⟨1379, "DU/2021/2333"⟩, ⟨1380, "DU/2021/2333"⟩, ⟨1384, "DU/2021/2333"⟩, ⟨1385, "DU/2021/2333"⟩, ⟨1386, "DU/2021/2333"⟩, ⟨1387, "DU/2021/2333"⟩, ⟨1436, "DU/1998/1118"⟩, ⟨1439, "DU/1974/141"⟩, ⟨1440, "DU/1974/141"⟩, ⟨1442, "DU/1974/141"⟩, ⟨1443, "DU/1974/141"⟩, ⟨1444, "DU/1974/141"⟩, ⟨1446, "DU/1974/141"⟩, ⟨1447, "DU/1974/141"⟩, ⟨1448, "DU/1974/141"⟩, ⟨1455, "DU/1999/636"⟩, ⟨1460, "DU/2011/235"⟩, ⟨1482, "DU/1999/636"⟩, ⟨1605, "DU/1984/24"⟩, ⟨1608, "DU/1984/24"⟩, ⟨1611, "DU/1984/24"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1713, "DU/1990/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_676

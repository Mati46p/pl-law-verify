import PlLaw.Ext

/-! DU/2002/1112: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1112
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/212" => .obowiazujacy
  | "DU/1959/213" => .obowiazujacy
  | "DU/1962/153" => .uchylony
  | "DU/1963/137" => .obowiazujacy
  | "DU/1969/210" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1976/130" => .obowiazujacy
  | "DU/1976/188" => .obowiazujacy
  | "DU/1976/227" => .obowiazujacy
  | "DU/1984/199" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1993/250" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1996/113" => .uchylony
  | "DU/1996/199" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1179" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1279" => .uchylony
  | "DU/1999/139" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/776" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/446" => .obowiazujacy
  | "DU/2000/462" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/601" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/991" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1079" => .uchylony
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/124" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | "DU/2001/1447" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/1634" => .uchylony
  | "DU/2001/1643" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/1803" => .uchylony
  | "DU/2001/1804" => .uchylony
  | "DU/2001/247" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/889" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/2" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/31" => .uchylony
  | "DU/2002/363" => .uchylony
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/820" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2002/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨39, "DU/1959/212"⟩, ⟨39, "DU/1963/137"⟩, ⟨39, "DU/1969/210"⟩, ⟨39, "DU/1976/130"⟩, ⟨39, "DU/1976/188"⟩, ⟨39, "DU/1976/227"⟩, ⟨39, "DU/1984/199"⟩, ⟨39, "DU/2000/446"⟩, ⟨83, "DU/1999/412"⟩, ⟨83, "DU/2000/136"⟩, ⟨83, "DU/2000/1268"⟩, ⟨83, "DU/2001/42"⟩, ⟨83, "DU/2001/1085"⟩, ⟨83, "DU/2002/253"⟩, ⟨182, "DU/1999/360"⟩, ⟨182, "DU/1999/778"⟩, ⟨182, "DU/1999/1255"⟩, ⟨182, "DU/2000/69"⟩, ⟨182, "DU/2000/136"⟩, ⟨182, "DU/2000/1041"⟩, ⟨182, "DU/2000/1315"⟩, ⟨182, "DU/2001/497"⟩, ⟨182, "DU/2001/961"⟩, ⟨182, "DU/2001/1070"⟩, ⟨182, "DU/2001/1116"⟩, ⟨182, "DU/2001/1368"⟩, ⟨182, "DU/2001/1623"⟩, ⟨182, "DU/2002/676"⟩, ⟨416, "DU/2000/136"⟩, ⟨416, "DU/2000/462"⟩, ⟨416, "DU/2001/1189"⟩, ⟨416, "DU/2001/1353"⟩, ⟨416, "DU/2001/1800"⟩, ⟨416, "DU/2002/676"⟩, ⟨517, "DU/2001/1447"⟩, ⟨517, "DU/2001/1800"⟩, ⟨517, "DU/2002/253"⟩, ⟨517, "DU/2002/676"⟩, ⟨517, "DU/2002/1070"⟩, ⟨517, "DU/1997/741"⟩, ⟨569, "DU/1991/351"⟩, ⟨569, "DU/1994/414"⟩, ⟨569, "DU/1996/496"⟩, ⟨569, "DU/1997/725"⟩, ⟨569, "DU/1997/770"⟩, ⟨569, "DU/1998/668"⟩, ⟨569, "DU/1998/1126"⟩, ⟨569, "DU/2000/1268"⟩, ⟨569, "DU/2002/558"⟩, ⟨1067, "DU/1959/213"⟩, ⟨1339, "DU/2000/958"⟩, ⟨1339, "DU/2000/1193"⟩, ⟨1339, "DU/2001/509"⟩, ⟨1339, "DU/2001/1115"⟩, ⟨1339, "DU/2002/2"⟩, ⟨1340, "DU/2000/1037"⟩, ⟨1340, "DU/2001/1117"⟩, ⟨1449, "DU/2001/1189"⟩, ⟨1449, "DU/2001/1800"⟩, ⟨1574, "DU/2001/1371"⟩, ⟨1574, "DU/1984/272"⟩, ⟨1581, "DU/2001/1085"⟩, ⟨1581, "DU/2001/1189"⟩, ⟨1581, "DU/2001/1623"⟩, ⟨1587, "DU/1997/661"⟩, ⟨1587, "DU/1997/770"⟩, ⟨1587, "DU/2001/1194"⟩, ⟨1588, "DU/1999/412"⟩, ⟨1588, "DU/2000/136"⟩, ⟨1588, "DU/2000/1268"⟩, ⟨1588, "DU/2001/42"⟩, ⟨1588, "DU/2001/1085"⟩, ⟨1588, "DU/2002/253"⟩, ⟨1589, "DU/2001/1115"⟩, ⟨1589, "DU/2002/253"⟩, ⟨1589, "DU/2002/676"⟩, ⟨1592, "DU/2001/1447"⟩, ⟨1592, "DU/2001/1800"⟩, ⟨1592, "DU/2002/253"⟩, ⟨1592, "DU/2002/676"⟩, ⟨1592, "DU/2002/1070"⟩, ⟨1592, "DU/1997/741"⟩, ⟨1593, "DU/2000/136"⟩, ⟨1593, "DU/2000/718"⟩, ⟨1593, "DU/2000/816"⟩, ⟨1593, "DU/2000/1158"⟩, ⟨1593, "DU/2000/1314"⟩, ⟨1593, "DU/2001/18"⟩, ⟨1593, "DU/2001/43"⟩, ⟨1593, "DU/2001/761"⟩, ⟨1593, "DU/2001/811"⟩, ⟨1593, "DU/2001/1116"⟩, ⟨1593, "DU/2001/1353"⟩, ⟨1593, "DU/2001/1371"⟩, ⟨1593, "DU/2001/1382"⟩, ⟨1593, "DU/2001/1800"⟩, ⟨1593, "DU/2002/253"⟩, ⟨1593, "DU/2002/365"⟩, ⟨1593, "DU/2002/676"⟩, ⟨1593, "DU/2002/804"⟩, ⟨1593, "DU/1997/943"⟩, ⟨1594, "DU/2000/958"⟩, ⟨1594, "DU/2000/1193"⟩, ⟨1594, "DU/2001/509"⟩, ⟨1594, "DU/2001/1115"⟩, ⟨1594, "DU/2002/2"⟩, ⟨1599, "DU/1984/272"⟩, ⟨1599, "DU/1987/180"⟩, ⟨1599, "DU/1989/192"⟩, ⟨1599, "DU/1997/554"⟩, ⟨1599, "DU/1998/668"⟩, ⟨1599, "DU/2000/1268"⟩, ⟨1616, "DU/1974/141"⟩, ⟨1620, "DU/1974/141"⟩, ⟨1631, "DU/1984/272"⟩, ⟨1631, "DU/1987/180"⟩, ⟨1631, "DU/1989/192"⟩, ⟨1631, "DU/1997/554"⟩, ⟨1631, "DU/1998/668"⟩, ⟨1631, "DU/2000/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨83, "DU/1999/139"⟩, ⟨83, "DU/1999/1279"⟩, ⟨83, "DU/2000/1157"⟩, ⟨83, "DU/2001/124"⟩, ⟨83, "DU/2001/1229"⟩, ⟨83, "DU/2001/1804"⟩, ⟨83, "DU/2002/984"⟩, ⟨83, "DU/1994/415"⟩, ⟨182, "DU/1998/1014"⟩, ⟨182, "DU/1999/485"⟩, ⟨182, "DU/2000/550"⟩, ⟨182, "DU/2000/1251"⟩, ⟨182, "DU/2001/499"⟩, ⟨182, "DU/2001/1082"⟩, ⟨182, "DU/2002/363"⟩, ⟨182, "DU/2002/984"⟩, ⟨416, "DU/1999/95"⟩, ⟨416, "DU/2001/247"⟩, ⟨416, "DU/2001/298"⟩, ⟨416, "DU/2001/580"⟩, ⟨517, "DU/2000/543"⟩, ⟨517, "DU/2002/984"⟩, ⟨569, "DU/1994/96"⟩, ⟨569, "DU/2001/1207"⟩, ⟨569, "DU/2002/984"⟩, ⟨1339, "DU/1999/1179"⟩, ⟨1339, "DU/2001/679"⟩, ⟨1339, "DU/2001/1643"⟩, ⟨1339, "DU/2002/995"⟩, ⟨1339, "DU/1999/1178"⟩, ⟨1449, "DU/2000/1319"⟩, ⟨1481, "DU/2000/1319"⟩, ⟨1574, "DU/2000/601"⟩, ⟨1574, "DU/2002/984"⟩, ⟨1581, "DU/2001/1079"⟩, ⟨1581, "DU/1991/492"⟩, ⟨1587, "DU/1993/250"⟩, ⟨1587, "DU/1994/96"⟩, ⟨1587, "DU/1999/776"⟩, ⟨1587, "DU/2000/489"⟩, ⟨1587, "DU/2000/991"⟩, ⟨1588, "DU/1999/139"⟩, ⟨1588, "DU/1999/1279"⟩, ⟨1588, "DU/2000/1157"⟩, ⟨1588, "DU/2001/124"⟩, ⟨1588, "DU/2001/1229"⟩, ⟨1588, "DU/2001/1804"⟩, ⟨1588, "DU/2002/984"⟩, ⟨1588, "DU/1994/415"⟩, ⟨1589, "DU/2001/889"⟩, ⟨1589, "DU/2002/31"⟩, ⟨1589, "DU/2002/820"⟩, ⟨1589, "DU/1996/113"⟩, ⟨1592, "DU/2000/543"⟩, ⟨1592, "DU/2002/984"⟩, ⟨1593, "DU/1999/928"⟩, ⟨1593, "DU/2000/489"⟩, ⟨1593, "DU/2000/550"⟩, ⟨1593, "DU/2000/852"⟩, ⟨1593, "DU/2001/475"⟩, ⟨1593, "DU/2001/634"⟩, ⟨1593, "DU/2001/954"⟩, ⟨1593, "DU/2001/1207"⟩, ⟨1593, "DU/2001/1229"⟩, ⟨1593, "DU/2001/1441"⟩, ⟨1593, "DU/2001/1450"⟩, ⟨1593, "DU/2002/655"⟩, ⟨1593, "DU/2002/820"⟩, ⟨1594, "DU/1999/1178"⟩, ⟨1594, "DU/2001/679"⟩, ⟨1594, "DU/2001/1634"⟩, ⟨1594, "DU/2002/995"⟩, ⟨1597, "DU/2001/1229"⟩, ⟨1597, "DU/2001/1803"⟩, ⟨1597, "DU/2002/984"⟩, ⟨1599, "DU/1962/153"⟩, ⟨1599, "DU/1988/324"⟩, ⟨1599, "DU/1996/199"⟩, ⟨1631, "DU/1962/153"⟩, ⟨1631, "DU/1988/324"⟩, ⟨1631, "DU/1996/199"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1112

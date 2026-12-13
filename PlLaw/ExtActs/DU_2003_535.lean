import PlLaw.Ext

/-! DU/2003/535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/835" => .uchylony
  | "DU/1934/836" => .uchylony
  | "DU/1946/197" => .uchylony
  | "DU/1946/321" => .uchylony
  | "DU/1946/329" => .uchylony
  | "DU/1950/349" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1976/122" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/81" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1984/242" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/320" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1996/646" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/1040" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/643" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/885" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1015" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/758" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/532" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/131" => .uchylony
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1316" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/554" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/819" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/1546" => .obowiazujacy
  | "DU/2001/1638" => .obowiazujacy
  | "DU/2001/1799" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/424" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/601" => .obowiazujacy
  | "DU/2001/635" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/91" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1102" => .obowiazujacy
  | "DU/2002/1176" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/1397" => .uchylony
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2002/1849" => .obowiazujacy
  | "DU/2002/2" => .obowiazujacy
  | "DU/2002/2055" => .obowiazujacy
  | "DU/2002/2058" => .obowiazujacy
  | "DU/2002/2074" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/265" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/694" => .uchylony
  | "DU/2002/764" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/360" => .obowiazujacy
  | "DU/2003/363" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/408" => .obowiazujacy
  | "DU/2003/424" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨65, "DU/2001/1189"⟩, ⟨65, "DU/2002/2"⟩, ⟨65, "DU/2003/408"⟩, ⟨65, "DU/1997/769"⟩, ⟨76, "DU/2001/1351"⟩, ⟨113, "DU/1964/296"⟩, ⟨128, "DU/1964/296"⟩, ⟨132, "DU/1964/296"⟩, ⟨144, "DU/1964/296"⟩, ⟨204, "DU/1964/296"⟩, ⟨210, "DU/1964/296"⟩, ⟨218, "DU/1964/296"⟩, ⟨300, "DU/2001/27"⟩, ⟨300, "DU/2001/601"⟩, ⟨300, "DU/2001/1802"⟩, ⟨300, "DU/2002/2058"⟩, ⟨341, "DU/1964/93"⟩, ⟨431, "DU/1964/93"⟩, ⟨435, "DU/1964/93"⟩, ⟨614, "DU/1997/769"⟩, ⟨647, "DU/1964/296"⟩, ⟨718, "DU/1964/93"⟩, ⟨750, "DU/1964/296"⟩, ⟨975, "DU/2000/1037"⟩, ⟨1051, "DU/1964/93"⟩, ⟨1073, "DU/1996/703"⟩, ⟨1073, "DU/1997/769"⟩, ⟨1073, "DU/1998/668"⟩, ⟨1073, "DU/2000/554"⟩, ⟨1073, "DU/2000/702"⟩, ⟨1073, "DU/2000/1193"⟩, ⟨1248, "DU/1964/296"⟩, ⟨1384, "DU/2000/958"⟩, ⟨1384, "DU/2000/1252"⟩, ⟨1384, "DU/2000/1316"⟩, ⟨1384, "DU/2001/1802"⟩, ⟨1388, "DU/2002/1070"⟩, ⟨1388, "DU/2002/1178"⟩, ⟨1388, "DU/2002/1208"⟩, ⟨1388, "DU/2002/1271"⟩, ⟨1388, "DU/2002/2074"⟩, ⟨1388, "DU/1997/939"⟩, ⟨1415, "DU/1997/940"⟩, ⟨1415, "DU/1998/669"⟩, ⟨1415, "DU/2000/70"⟩, ⟨1415, "DU/2000/702"⟩, ⟨1415, "DU/2001/148"⟩, ⟨1415, "DU/2001/459"⟩, ⟨1415, "DU/2002/1070"⟩, ⟨1415, "DU/2002/1271"⟩, ⟨1669, "DU/1964/93"⟩, ⟨1669, "DU/1971/252"⟩, ⟨1669, "DU/1982/81"⟩, ⟨1669, "DU/1982/147"⟩, ⟨1669, "DU/1982/210"⟩, ⟨1669, "DU/1989/11"⟩, ⟨1669, "DU/1990/198"⟩, ⟨1669, "DU/1990/321"⟩, ⟨1669, "DU/1991/464"⟩, ⟨1669, "DU/1991/496"⟩, ⟨1669, "DU/1993/78"⟩, ⟨1669, "DU/1994/388"⟩, ⟨1669, "DU/1995/417"⟩, ⟨1669, "DU/1996/542"⟩, ⟨1669, "DU/1996/646"⟩, ⟨1669, "DU/1996/703"⟩, ⟨1669, "DU/1997/272"⟩, ⟨1669, "DU/1997/741"⟩, ⟨1669, "DU/1997/1040"⟩, ⟨1669, "DU/1998/668"⟩, ⟨1669, "DU/1998/758"⟩, ⟨1669, "DU/1999/532"⟩, ⟨1669, "DU/2000/983"⟩, ⟨1669, "DU/2001/91"⟩, ⟨1669, "DU/2001/733"⟩, ⟨1669, "DU/2001/1638"⟩, ⟨1669, "DU/2003/408"⟩, ⟨1672, "DU/1964/296"⟩, ⟨1672, "DU/1965/113"⟩, ⟨1672, "DU/1975/234"⟩, ⟨1672, "DU/1982/82"⟩, ⟨1672, "DU/1982/210"⟩, ⟨1672, "DU/1983/33"⟩, ⟨1672, "DU/1985/86"⟩, ⟨1672, "DU/1987/123"⟩, ⟨1672, "DU/1990/198"⟩, ⟨1672, "DU/1990/306"⟩, ⟨1672, "DU/1990/318"⟩, ⟨1672, "DU/1991/24"⟩, ⟨1672, "DU/1991/92"⟩, ⟨1672, "DU/1991/496"⟩, ⟨1672, "DU/1993/53"⟩, ⟨1672, "DU/1995/417"⟩, ⟨1672, "DU/1996/110"⟩, ⟨1672, "DU/1996/189"⟩, ⟨1672, "DU/1996/350"⟩, ⟨1672, "DU/1996/703"⟩, ⟨1672, "DU/1997/270"⟩, ⟨1672, "DU/1997/348"⟩, ⟨1672, "DU/1997/471"⟩, ⟨1672, "DU/1997/752"⟩, ⟨1672, "DU/1997/769"⟩, ⟨1672, "DU/1997/934"⟩, ⟨1672, "DU/1997/940"⟩, ⟨1672, "DU/1998/668"⟩, ⟨1672, "DU/1998/757"⟩, ⟨1672, "DU/1999/532"⟩, ⟨1672, "DU/2000/269"⟩, ⟨1672, "DU/2000/552"⟩, ⟨1672, "DU/2000/665"⟩, ⟨1672, "DU/2000/1037"⟩, ⟨1672, "DU/2000/1314"⟩, ⟨1672, "DU/2001/27"⟩, ⟨1672, "DU/2001/508"⟩, ⟨1672, "DU/2001/635"⟩, ⟨1672, "DU/2001/1069"⟩, ⟨1672, "DU/2001/1070"⟩, ⟨1672, "DU/2001/1353"⟩, ⟨1672, "DU/2001/1368"⟩, ⟨1672, "DU/2001/1546"⟩, ⟨1672, "DU/2002/253"⟩, ⟨1672, "DU/2002/265"⟩, ⟨1672, "DU/2002/676"⟩, ⟨1672, "DU/2002/764"⟩, ⟨1672, "DU/2002/1069"⟩, ⟨1672, "DU/2002/1102"⟩, ⟨1672, "DU/2002/1271"⟩, ⟨1672, "DU/2002/1849"⟩, ⟨1672, "DU/2002/2058"⟩, ⟨1672, "DU/2003/360"⟩, ⟨1672, "DU/2003/363"⟩, ⟨1673, "DU/1997/272"⟩, ⟨1673, "DU/1997/554"⟩, ⟨1673, "DU/1997/769"⟩, ⟨1673, "DU/1997/934"⟩, ⟨1673, "DU/1999/1255"⟩, ⟨1673, "DU/2000/483"⟩, ⟨1673, "DU/2000/552"⟩, ⟨1673, "DU/2000/1193"⟩, ⟨1673, "DU/2001/961"⟩, ⟨1673, "DU/2001/1084"⟩, ⟨1673, "DU/2001/1189"⟩, ⟨1673, "DU/2002/253"⟩, ⟨1673, "DU/2002/365"⟩, ⟨1673, "DU/2002/1271"⟩, ⟨1676, "DU/1994/591"⟩, ⟨1679, "DU/2000/958"⟩, ⟨1679, "DU/2000/1252"⟩, ⟨1679, "DU/2000/1316"⟩, ⟨1679, "DU/2001/1802"⟩, ⟨1681, "DU/2003/535"⟩, ⟨1685, "DU/2003/535"⟩, ⟨1690, "DU/2002/2055"⟩, ⟨1690, "DU/1996/561"⟩, ⟨1691, "DU/2001/1189"⟩, ⟨1691, "DU/2002/2"⟩, ⟨1691, "DU/2003/408"⟩, ⟨1691, "DU/1997/769"⟩, ⟨1700, "DU/2002/1070"⟩, ⟨1700, "DU/2002/1178"⟩, ⟨1700, "DU/2002/1208"⟩, ⟨1700, "DU/2002/1271"⟩, ⟨1700, "DU/2002/2074"⟩, ⟨1700, "DU/1997/939"⟩, ⟨1705, "DU/1997/940"⟩, ⟨1705, "DU/1998/669"⟩, ⟨1705, "DU/2000/70"⟩, ⟨1705, "DU/2000/702"⟩, ⟨1705, "DU/2001/148"⟩, ⟨1705, "DU/2001/459"⟩, ⟨1705, "DU/2002/1070"⟩, ⟨1705, "DU/2002/1271"⟩, ⟨1706, "DU/2000/306"⟩, ⟨1706, "DU/2001/924"⟩, ⟨1706, "DU/2001/1799"⟩, ⟨1707, "DU/2001/1189"⟩, ⟨1707, "DU/2001/1800"⟩, ⟨1707, "DU/2002/1102"⟩, ⟨1707, "DU/2002/1360"⟩, ⟨1708, "DU/2001/1351"⟩, ⟨1711, "DU/2003/535"⟩, ⟨1729, "DU/1995/426"⟩, ⟨1729, "DU/1996/189"⟩, ⟨1729, "DU/1996/496"⟩, ⟨1729, "DU/1996/703"⟩, ⟨1729, "DU/1997/349"⟩, ⟨1729, "DU/1997/770"⟩, ⟨1729, "DU/1997/940"⟩, ⟨1729, "DU/1998/756"⟩, ⟨1729, "DU/2000/306"⟩, ⟨1729, "DU/2000/948"⟩, ⟨1729, "DU/2000/1037"⟩, ⟨1729, "DU/2000/1193"⟩, ⟨1729, "DU/2001/18"⟩, ⟨1731, "DU/1996/189"⟩, ⟨1731, "DU/1997/770"⟩, ⟨1733, "DU/2002/1800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨65, "DU/2001/209"⟩, ⟨65, "DU/2002/984"⟩, ⟨1384, "DU/2000/131"⟩, ⟨1384, "DU/1995/18"⟩, ⟨1388, "DU/2002/665"⟩, ⟨1388, "DU/2002/1385"⟩, ⟨1388, "DU/2003/424"⟩, ⟨1669, "DU/1976/122"⟩, ⟨1669, "DU/1984/242"⟩, ⟨1669, "DU/1985/99"⟩, ⟨1669, "DU/1990/464"⟩, ⟨1669, "DU/1994/96"⟩, ⟨1669, "DU/1994/509"⟩, ⟨1669, "DU/1997/751"⟩, ⟨1669, "DU/2000/271"⟩, ⟨1669, "DU/2000/855"⟩, ⟨1669, "DU/2000/1191"⟩, ⟨1669, "DU/2001/1450"⟩, ⟨1669, "DU/2002/984"⟩, ⟨1669, "DU/2002/1176"⟩, ⟨1672, "DU/1974/157"⟩, ⟨1672, "DU/1974/231"⟩, ⟨1672, "DU/1984/241"⟩, ⟨1672, "DU/1988/324"⟩, ⟨1672, "DU/1989/21"⟩, ⟨1672, "DU/1989/175"⟩, ⟨1672, "DU/1990/88"⟩, ⟨1672, "DU/1990/464"⟩, ⟨1672, "DU/1994/509"⟩, ⟨1672, "DU/1997/643"⟩, ⟨1672, "DU/1997/882"⟩, ⟨1672, "DU/1997/944"⟩, ⟨1672, "DU/2000/852"⟩, ⟨1672, "DU/2000/1191"⟩, ⟨1672, "DU/2000/1319"⟩, ⟨1673, "DU/1996/62"⟩, ⟨1673, "DU/1997/685"⟩, ⟨1673, "DU/1998/1015"⟩, ⟨1673, "DU/1999/483"⟩, ⟨1673, "DU/1999/1178"⟩, ⟨1673, "DU/2000/819"⟩, ⟨1673, "DU/2000/1216"⟩, ⟨1673, "DU/2001/424"⟩, ⟨1673, "DU/2003/424"⟩, ⟨1673, "DU/1990/344"⟩, ⟨1676, "DU/2002/694"⟩, ⟨1679, "DU/2000/131"⟩, ⟨1679, "DU/1995/18"⟩, ⟨1690, "DU/2002/1397"⟩, ⟨1691, "DU/2001/209"⟩, ⟨1691, "DU/2002/984"⟩, ⟨1700, "DU/2002/665"⟩, ⟨1700, "DU/2002/1385"⟩, ⟨1700, "DU/2003/424"⟩, ⟨1706, "DU/2002/984"⟩, ⟨1706, "DU/2003/391"⟩, ⟨1707, "DU/2000/1319"⟩, ⟨1729, "DU/1991/512"⟩, ⟨1729, "DU/1994/1"⟩, ⟨1729, "DU/1996/43"⟩, ⟨1729, "DU/1997/153"⟩, ⟨1729, "DU/1997/751"⟩, ⟨1730, "DU/1934/835"⟩, ⟨1730, "DU/1946/197"⟩, ⟨1730, "DU/1946/321"⟩, ⟨1730, "DU/1946/329"⟩, ⟨1731, "DU/1934/836"⟩, ⟨1731, "DU/1950/349"⟩, ⟨1731, "DU/1990/320"⟩, ⟨1731, "DU/1996/43"⟩, ⟨1731, "DU/1997/592"⟩, ⟨1731, "DU/1997/885"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_535

import PlLaw.Ext

/-! DU/2001/1800: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1800
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/262" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/443" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1993/1" => .uchylony
  | "DU/1993/247" => .uchylony
  | "DU/1993/248" => .uchylony
  | "DU/1993/249" => .uchylony
  | "DU/1994/165" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/701" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/494" => .uchylony
  | "DU/1996/495" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1042" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/469" => .uchylony
  | "DU/1997/495" => .uchylony
  | "DU/1997/509" => .uchylony
  | "DU/1997/55" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/688" => .uchylony
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/885" => .uchylony
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/945" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1065" => .obowiazujacy
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/202" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/773" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1042" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/437" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/500" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/1999/929" => .uchylony
  | "DU/1999/934" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2000/1092" => .uchylony
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1126" => .uchylony
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1167" => .uchylony
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/272" => .uchylony
  | "DU/2000/462" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/5" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/648" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1067" => .uchylony
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1197" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1208" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1321" => .uchylony
  | "DU/2001/1323" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1362" => .uchylony
  | "DU/2001/1367" => .uchylony
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | "DU/2001/1447" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/167" => .obowiazujacy
  | "DU/2001/1784" => .obowiazujacy
  | "DU/2001/1792" => .obowiazujacy
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2001/1799" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/247" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/465" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/506" => .obowiazujacy
  | "DU/2001/577" => .uchylony
  | "DU/2001/580" => .uchylony
  | "DU/2001/603" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/808" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/813" => .uchylony
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/925" => .uchylony
  | "DU/2001/937" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2001/1116"⟩, ⟨0, "DU/2001/1799"⟩, ⟨0, "DU/1996/492"⟩, ⟨46, "DU/2000/136"⟩, ⟨46, "DU/2000/718"⟩, ⟨46, "DU/2000/816"⟩, ⟨46, "DU/2000/1158"⟩, ⟨46, "DU/2000/1314"⟩, ⟨46, "DU/2001/18"⟩, ⟨46, "DU/2001/43"⟩, ⟨46, "DU/2001/761"⟩, ⟨46, "DU/2001/811"⟩, ⟨46, "DU/2001/1116"⟩, ⟨46, "DU/2001/1353"⟩, ⟨46, "DU/2001/1371"⟩, ⟨46, "DU/2001/1382"⟩, ⟨46, "DU/1997/943"⟩, ⟨63, "DU/1992/174"⟩, ⟨63, "DU/1992/254"⟩, ⟨63, "DU/1996/56"⟩, ⟨63, "DU/1996/496"⟩, ⟨63, "DU/1997/31"⟩, ⟨63, "DU/1997/554"⟩, ⟨63, "DU/1997/770"⟩, ⟨63, "DU/1998/961"⟩, ⟨63, "DU/2000/136"⟩, ⟨63, "DU/2001/506"⟩, ⟨63, "DU/2001/877"⟩, ⟨63, "DU/2001/961"⟩, ⟨63, "DU/2001/1189"⟩, ⟨63, "DU/2001/1194"⟩, ⟨63, "DU/2001/1353"⟩, ⟨66, "DU/1997/678"⟩, ⟨66, "DU/1997/753"⟩, ⟨66, "DU/1997/770"⟩, ⟨66, "DU/1998/1117"⟩, ⟨66, "DU/1999/7"⟩, ⟨66, "DU/2001/961"⟩, ⟨73, "DU/2001/1405"⟩, ⟨74, "DU/1981/101"⟩, ⟨74, "DU/1982/214"⟩, ⟨74, "DU/1987/123"⟩, ⟨74, "DU/1989/178"⟩, ⟨74, "DU/1991/443"⟩, ⟨74, "DU/1995/701"⟩, ⟨74, "DU/1996/350"⟩, ⟨74, "DU/1996/496"⟩, ⟨74, "DU/1998/1016"⟩, ⟨74, "DU/1998/1065"⟩, ⟨74, "DU/1999/1255"⟩, ⟨74, "DU/2000/69"⟩, ⟨74, "DU/2000/552"⟩, ⟨74, "DU/2001/1784"⟩, ⟨75, "DU/2001/465"⟩, ⟨75, "DU/2001/877"⟩, ⟨75, "DU/2001/1084"⟩, ⟨75, "DU/2001/1149"⟩, ⟨75, "DU/2001/1189"⟩, ⟨75, "DU/2001/1353"⟩, ⟨75, "DU/1990/179"⟩, ⟨76, "DU/2001/1323"⟩, ⟨76, "DU/2001/1793"⟩, ⟨76, "DU/1991/464"⟩, ⟨82, "DU/1992/428"⟩, ⟨86, "DU/2000/1268"⟩, ⟨95, "DU/1997/272"⟩, ⟨95, "DU/1997/770"⟩, ⟨95, "DU/2000/1268"⟩, ⟨95, "DU/2001/636"⟩, ⟨96, "DU/2000/1268"⟩, ⟨96, "DU/2001/636"⟩, ⟨96, "DU/2001/1382"⟩, ⟨102, "DU/1996/496"⟩, ⟨102, "DU/1997/554"⟩, ⟨102, "DU/1997/726"⟩, ⟨102, "DU/1998/668"⟩, ⟨102, "DU/2000/1268"⟩, ⟨102, "DU/2001/1190"⟩, ⟨110, "DU/2000/136"⟩, ⟨110, "DU/2000/1027"⟩, ⟨118, "DU/2000/1268"⟩, ⟨118, "DU/2001/42"⟩, ⟨118, "DU/2001/1085"⟩, ⟨118, "DU/2001/1190"⟩, ⟨118, "DU/2001/1439"⟩, ⟨118, "DU/1994/414"⟩, ⟨124, "DU/1995/59"⟩, ⟨125, "DU/1995/433"⟩, ⟨125, "DU/1996/496"⟩, ⟨125, "DU/1997/31"⟩, ⟨125, "DU/1997/506"⟩, ⟨125, "DU/1997/678"⟩, ⟨125, "DU/1998/668"⟩, ⟨125, "DU/1999/964"⟩, ⟨125, "DU/1999/1063"⟩, ⟨125, "DU/2000/70"⟩, ⟨125, "DU/2001/24"⟩, ⟨125, "DU/2001/877"⟩, ⟨125, "DU/2001/1085"⟩, ⟨125, "DU/2001/1368"⟩, ⟨142, "DU/2001/27"⟩, ⟨142, "DU/2001/167"⟩, ⟨142, "DU/1995/654"⟩, ⟨150, "DU/1996/56"⟩, ⟨150, "DU/1996/474"⟩, ⟨150, "DU/1997/770"⟩, ⟨150, "DU/2001/1353"⟩, ⟨153, "DU/1996/496"⟩, ⟨153, "DU/1997/554"⟩, ⟨153, "DU/1999/1255"⟩, ⟨153, "DU/2001/877"⟩, ⟨153, "DU/2001/1149"⟩, ⟨153, "DU/2001/1189"⟩, ⟨156, "DU/1996/775"⟩, ⟨156, "DU/1997/770"⟩, ⟨156, "DU/2000/1041"⟩, ⟨189, "DU/1996/622"⟩, ⟨189, "DU/1997/770"⟩, ⟨189, "DU/2001/1085"⟩, ⟨190, "DU/1997/348"⟩, ⟨190, "DU/1997/1042"⟩, ⟨190, "DU/1998/594"⟩, ⟨190, "DU/1998/668"⟩, ⟨190, "DU/1998/1126"⟩, ⟨190, "DU/1999/980"⟩, ⟨190, "DU/1999/1042"⟩, ⟨190, "DU/1999/1255"⟩, ⟨190, "DU/2000/555"⟩, ⟨190, "DU/2000/1099"⟩, ⟨199, "DU/1998/668"⟩, ⟨199, "DU/2000/948"⟩, ⟨199, "DU/2000/1268"⟩, ⟨199, "DU/2000/1314"⟩, ⟨205, "DU/1998/669"⟩, ⟨205, "DU/1998/715"⟩, ⟨205, "DU/2000/702"⟩, ⟨205, "DU/2000/1037"⟩, ⟨205, "DU/2000/1099"⟩, ⟨205, "DU/2000/1315"⟩, ⟨205, "DU/2001/1189"⟩, ⟨205, "DU/2001/1351"⟩, ⟨205, "DU/2001/1799"⟩, ⟨213, "DU/2001/1447"⟩, ⟨213, "DU/1997/741"⟩, ⟨214, "DU/1997/776"⟩, ⟨214, "DU/1997/1082"⟩, ⟨214, "DU/1998/628"⟩, ⟨214, "DU/1998/668"⟩, ⟨214, "DU/1998/887"⟩, ⟨214, "DU/1998/1019"⟩, ⟨214, "DU/1998/1118"⟩, ⟨214, "DU/1999/486"⟩, ⟨214, "DU/1999/1001"⟩, ⟨214, "DU/1999/1101"⟩, ⟨214, "DU/1999/1280"⟩, ⟨214, "DU/2000/1249"⟩, ⟨214, "DU/2001/459"⟩, ⟨214, "DU/2001/1368"⟩, ⟨214, "DU/2001/1444"⟩, ⟨214, "DU/2001/1792"⟩, ⟨215, "DU/1997/938"⟩, ⟨215, "DU/2000/648"⟩, ⟨215, "DU/2000/718"⟩, ⟨215, "DU/2000/1252"⟩, ⟨215, "DU/2001/64"⟩, ⟨215, "DU/2001/1189"⟩, ⟨215, "DU/2001/1784"⟩, ⟨217, "DU/1999/778"⟩, ⟨217, "DU/1999/1255"⟩, ⟨217, "DU/2001/1116"⟩, ⟨217, "DU/2001/1194"⟩, ⟨232, "DU/2000/136"⟩, ⟨232, "DU/2000/462"⟩, ⟨232, "DU/2001/1189"⟩, ⟨232, "DU/2001/1353"⟩, ⟨235, "DU/2000/1041"⟩, ⟨235, "DU/2000/1158"⟩, ⟨235, "DU/2001/497"⟩, ⟨235, "DU/2001/1085"⟩, ⟨235, "DU/2001/1197"⟩, ⟨250, "DU/2001/18"⟩, ⟨250, "DU/2001/1085"⟩, ⟨256, "DU/2001/1189"⟩, ⟨257, "DU/2001/636"⟩, ⟨269, "DU/2001/1793"⟩, ⟨270, "DU/2001/1189"⟩, ⟨271, "DU/2001/1353"⟩, ⟨289, "DU/1998/668"⟩, ⟨289, "DU/2000/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/929"⟩, ⟨46, "DU/1999/928"⟩, ⟨46, "DU/2000/489"⟩, ⟨46, "DU/2000/550"⟩, ⟨46, "DU/2000/852"⟩, ⟨46, "DU/2001/475"⟩, ⟨46, "DU/2001/634"⟩, ⟨46, "DU/2001/954"⟩, ⟨46, "DU/2001/1207"⟩, ⟨46, "DU/2001/1229"⟩, ⟨46, "DU/2001/1441"⟩, ⟨46, "DU/2001/1450"⟩, ⟨63, "DU/1992/16"⟩, ⟨63, "DU/1994/165"⟩, ⟨63, "DU/1996/44"⟩, ⟨63, "DU/1997/153"⟩, ⟨63, "DU/1997/495"⟩, ⟨63, "DU/1997/944"⟩, ⟨63, "DU/1998/1114"⟩, ⟨63, "DU/1999/500"⟩, ⟨63, "DU/2000/1156"⟩, ⟨63, "DU/2001/925"⟩, ⟨63, "DU/1967/220"⟩, ⟨66, "DU/1997/55"⟩, ⟨66, "DU/1997/688"⟩, ⟨66, "DU/1997/944"⟩, ⟨66, "DU/2001/925"⟩, ⟨66, "DU/1970/134"⟩, ⟨73, "DU/2001/1362"⟩, ⟨73, "DU/1981/23"⟩, ⟨74, "DU/1985/98"⟩, ⟨74, "DU/1985/262"⟩, ⟨74, "DU/1993/1"⟩, ⟨74, "DU/1995/163"⟩, ⟨74, "DU/1996/402"⟩, ⟨74, "DU/1996/647"⟩, ⟨74, "DU/1997/469"⟩, ⟨74, "DU/1997/883"⟩, ⟨75, "DU/2000/1092"⟩, ⟨75, "DU/2001/1367"⟩, ⟨76, "DU/2001/603"⟩, ⟨76, "DU/2001/1229"⟩, ⟨82, "DU/2001/577"⟩, ⟨86, "DU/1993/247"⟩, ⟨86, "DU/1998/202"⟩, ⟨95, "DU/1993/248"⟩, ⟨95, "DU/2000/489"⟩, ⟨96, "DU/1993/249"⟩, ⟨102, "DU/1994/96"⟩, ⟨102, "DU/1997/885"⟩, ⟨102, "DU/2000/1157"⟩, ⟨102, "DU/2001/1229"⟩, ⟨110, "DU/1998/773"⟩, ⟨110, "DU/1999/437"⟩, ⟨110, "DU/2000/1167"⟩, ⟨110, "DU/2001/580"⟩, ⟨110, "DU/2001/813"⟩, ⟨110, "DU/2001/1208"⟩, ⟨110, "DU/2001/1403"⟩, ⟨110, "DU/1994/344"⟩, ⟨118, "DU/2000/1126"⟩, ⟨118, "DU/2000/1157"⟩, ⟨118, "DU/2001/1229"⟩, ⟨124, "DU/2001/937"⟩, ⟨125, "DU/2000/550"⟩, ⟨142, "DU/2000/1070"⟩, ⟨150, "DU/1997/944"⟩, ⟨150, "DU/1999/95"⟩, ⟨153, "DU/1996/283"⟩, ⟨153, "DU/1997/153"⟩, ⟨153, "DU/1997/883"⟩, ⟨153, "DU/2000/5"⟩, ⟨156, "DU/1996/405"⟩, ⟨156, "DU/1997/509"⟩, ⟨156, "DU/2000/550"⟩, ⟨179, "DU/1996/494"⟩, ⟨189, "DU/1997/369"⟩, ⟨189, "DU/2000/272"⟩, ⟨190, "DU/2000/489"⟩, ⟨199, "DU/1997/591"⟩, ⟨199, "DU/1999/934"⟩, ⟨205, "DU/1997/754"⟩, ⟨205, "DU/1997/945"⟩, ⟨205, "DU/2000/270"⟩, ⟨205, "DU/2000/1191"⟩, ⟨205, "DU/2000/1216"⟩, ⟨213, "DU/2000/543"⟩, ⟨214, "DU/2000/550"⟩, ⟨214, "DU/2001/1080"⟩, ⟨215, "DU/1998/1063"⟩, ⟨216, "DU/1998/1121"⟩, ⟨216, "DU/2000/550"⟩, ⟨216, "DU/2001/808"⟩, ⟨217, "DU/1999/483"⟩, ⟨217, "DU/2001/1403"⟩, ⟨232, "DU/1999/95"⟩, ⟨232, "DU/2001/247"⟩, ⟨232, "DU/2001/298"⟩, ⟨232, "DU/2001/580"⟩, ⟨235, "DU/2000/550"⟩, ⟨238, "DU/2000/852"⟩, ⟨238, "DU/2001/1321"⟩, ⟨256, "DU/2000/1319"⟩, ⟨266, "DU/2001/1067"⟩, ⟨269, "DU/2001/1080"⟩, ⟨289, "DU/1996/495"⟩, ⟨289, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1800

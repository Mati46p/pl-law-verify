import PlLaw.Ext

/-! DU/2006/708: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_708
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1962/49" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1972/345" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1982/145" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/255" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/575" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/428" => .uchylony
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/353" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/388" => .uchylony
  | "DU/2001/475" => .uchylony
  | "DU/2001/857" => .uchylony
  | "DU/2001/960" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1059" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1761" => .uchylony
  | "DU/2002/2019" => .obowiazujacy
  | "DU/2002/58" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2003/1548" => .uchylony
  | "DU/2003/2199" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1641" => .uchylony
  | "DU/2004/1667" => .uchylony
  | "DU/2004/1689" => .uchylony
  | "DU/2004/1712" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/1925" => .obowiazujacy
  | "DU/2004/2086" => .uchylony
  | "DU/2004/2128" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/219" => .uchylony
  | "DU/2004/2249" => .obowiazujacy
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2004/2416" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2004/2681" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/2742" => .obowiazujacy
  | "DU/2004/285" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2004/525" => .uchylony
  | "DU/2004/65" => .uchylony
  | "DU/2004/66" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1019" => .uchylony
  | "DU/2005/1110" => .obowiazujacy
  | "DU/2005/113" => .obowiazujacy
  | "DU/2005/1202" => .obowiazujacy
  | "DU/2005/1221" => .uchylony
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2005/1362" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1420" => .uchylony
  | "DU/2005/1496" => .uchylony
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1606" => .uchylony
  | "DU/2005/1631" => .uchylony
  | "DU/2005/1954" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/398" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2005/788" => .obowiazujacy
  | "DU/2005/852" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2006/319" => .obowiazujacy
  | "DU/2006/328" => .obowiazujacy
  | "DU/2006/501" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2006/667" => .uchylony
  | "DU/2006/673" => .uchylony
  | "DU/2006/696" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1997/553"⟩, ⟨6, "DU/2006/319"⟩, ⟨12, "DU/1997/679"⟩, ⟨12, "DU/1997/553"⟩, ⟨13, "DU/2000/1037"⟩, ⟨13, "DU/2005/1538"⟩, ⟨13, "DU/1997/553"⟩, ⟨14, "DU/1997/604"⟩, ⟨15, "DU/1999/930"⟩, ⟨16, "DU/1997/679"⟩, ⟨17, "DU/1990/255"⟩, ⟨19, "DU/1997/553"⟩, ⟨47, "DU/1998/1016"⟩, ⟨76, "DU/1997/555"⟩, ⟨76, "DU/1997/557"⟩, ⟨77, "DU/1997/555"⟩, ⟨94, "DU/1997/555"⟩, ⟨124, "DU/2002/1679"⟩, ⟨124, "DU/2004/2407"⟩, ⟨124, "DU/2005/1314"⟩, ⟨142, "DU/1997/555"⟩, ⟨146, "DU/1997/555"⟩, ⟨166, "DU/1997/555"⟩, ⟨174, "DU/2002/1271"⟩, ⟨174, "DU/2004/285"⟩, ⟨185, "DU/2005/1537"⟩, ⟨185, "DU/2005/1538"⟩, ⟨185, "DU/2000/1099"⟩, ⟨188, "DU/2005/1538"⟩, ⟨206, "DU/1964/93"⟩, ⟨222, "DU/1964/93"⟩, ⟨251, "DU/1997/679"⟩, ⟨349, "DU/1997/555"⟩, ⟨361, "DU/1998/1016"⟩, ⟨397, "DU/1974/141"⟩, ⟨442, "DU/1997/679"⟩, ⟨451, "DU/1997/679"⟩, ⟨483, "DU/1997/679"⟩, ⟨509, "DU/1994/214"⟩, ⟨511, "DU/1998/887"⟩, ⟨514, "DU/1998/1118"⟩, ⟨521, "DU/1998/1118"⟩, ⟨523, "DU/1974/141"⟩, ⟨882, "DU/1997/555"⟩, ⟨925, "DU/2005/788"⟩, ⟨926, "DU/1964/296"⟩, ⟨934, "DU/1966/151"⟩, ⟨940, "DU/2004/2742"⟩, ⟨952, "DU/1974/141"⟩, ⟨953, "DU/1982/145"⟩, ⟨954, "DU/1983/173"⟩, ⟨965, "DU/1985/49"⟩, ⟨968, "DU/1985/60"⟩, ⟨972, "DU/1990/179"⟩, ⟨973, "DU/1990/255"⟩, ⟨974, "DU/1990/462"⟩, ⟨977, "DU/1991/236"⟩, ⟨978, "DU/1991/350"⟩, ⟨979, "DU/1991/400"⟩, ⟨987, "DU/1991/464"⟩, ⟨988, "DU/1992/450"⟩, ⟨988, "DU/1999/1177"⟩, ⟨988, "DU/2000/718"⟩, ⟨988, "DU/2002/676"⟩, ⟨989, "DU/1994/36"⟩, ⟨994, "DU/1994/214"⟩, ⟨1013, "DU/2005/1110"⟩, ⟨1013, "DU/1995/433"⟩, ⟨1014, "DU/2005/113"⟩, ⟨1014, "DU/1995/702"⟩, ⟨1018, "DU/1996/350"⟩, ⟨1019, "DU/1997/348"⟩, ⟨1021, "DU/1997/557"⟩, ⟨1024, "DU/1997/555"⟩, ⟨1028, "DU/1997/602"⟩, ⟨1047, "DU/1997/679"⟩, ⟨1048, "DU/1997/741"⟩, ⟨1049, "DU/1997/740"⟩, ⟨1050, "DU/2005/1202"⟩, ⟨1050, "DU/2005/1538"⟩, ⟨1050, "DU/1997/934"⟩, ⟨1051, "DU/1997/926"⟩, ⟨1056, "DU/1997/939"⟩, ⟨1062, "DU/2002/1271"⟩, ⟨1062, "DU/2004/285"⟩, ⟨1063, "DU/1997/943"⟩, ⟨1064, "DU/1997/1080"⟩, ⟨1065, "DU/1998/887"⟩, ⟨1069, "DU/1998/1118"⟩, ⟨1078, "DU/1998/1016"⟩, ⟨1094, "DU/1999/548"⟩, ⟨1094, "DU/2002/676"⟩, ⟨1099, "DU/2004/959"⟩, ⟨1099, "DU/1999/549"⟩, ⟨1104, "DU/2004/2703"⟩, ⟨1104, "DU/2005/1399"⟩, ⟨1107, "DU/1999/930"⟩, ⟨1113, "DU/1999/1255"⟩, ⟨1116, "DU/2000/580"⟩, ⟨1117, "DU/2005/2253"⟩, ⟨1117, "DU/2006/501"⟩, ⟨1117, "DU/2000/718"⟩, ⟨1122, "DU/2006/378"⟩, ⟨1122, "DU/2001/18"⟩, ⟨1123, "DU/2000/1321"⟩, ⟨1123, "DU/2002/676"⟩, ⟨1123, "DU/2004/959"⟩, ⟨1124, "DU/2004/2135"⟩, ⟨1127, "DU/2001/1189"⟩, ⟨1128, "DU/2002/676"⟩, ⟨1140, "DU/2002/1007"⟩, ⟨1140, "DU/2002/2019"⟩, ⟨1140, "DU/2004/2249"⟩, ⟨1141, "DU/2002/1112"⟩, ⟨1146, "DU/2003/2255"⟩, ⟨1158, "DU/2004/1925"⟩, ⟨1161, "DU/2004/2135"⟩, ⟨1162, "DU/2005/852"⟩, ⟨1163, "DU/2006/319"⟩, ⟨1164, "DU/2006/328"⟩, ⟨1165, "DU/2005/1538"⟩, ⟨1167, "DU/2002/676"⟩, ⟨1176, "DU/2002/676"⟩, ⟨1177, "DU/1990/179"⟩, ⟨1178, "DU/1990/462"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2005/2104"⟩, ⟨6, "DU/2005/1420"⟩, ⟨14, "DU/2001/857"⟩, ⟨174, "DU/2002/926"⟩, ⟨174, "DU/2004/219"⟩, ⟨174, "DU/1997/883"⟩, ⟨185, "DU/2005/1019"⟩, ⟨224, "DU/1999/428"⟩, ⟨224, "DU/1997/443"⟩, ⟨254, "DU/2005/2104"⟩, ⟨501, "DU/1972/345"⟩, ⟨509, "DU/2004/67"⟩, ⟨514, "DU/2004/353"⟩, ⟨523, "DU/1998/94"⟩, ⟨925, "DU/2000/353"⟩, ⟨925, "DU/2001/475"⟩, ⟨925, "DU/2003/1175"⟩, ⟨925, "DU/1962/49"⟩, ⟨934, "DU/2005/1954"⟩, ⟨940, "DU/2004/2416"⟩, ⟨940, "DU/2005/1496"⟩, ⟨940, "DU/1967/220"⟩, ⟨951, "DU/2001/960"⟩, ⟨951, "DU/1974/85"⟩, ⟨952, "DU/1998/94"⟩, ⟨953, "DU/2002/1059"⟩, ⟨954, "DU/2006/673"⟩, ⟨965, "DU/1998/575"⟩, ⟨968, "DU/2004/2086"⟩, ⟨969, "DU/2001/388"⟩, ⟨969, "DU/1985/170"⟩, ⟨972, "DU/2002/58"⟩, ⟨974, "DU/2005/1997"⟩, ⟨978, "DU/2000/176"⟩, ⟨979, "DU/2006/667"⟩, ⟨984, "DU/2004/65"⟩, ⟨984, "DU/1991/442"⟩, ⟨987, "DU/2004/2128"⟩, ⟨989, "DU/2004/66"⟩, ⟨994, "DU/2004/67"⟩, ⟨1013, "DU/2005/398"⟩, ⟨1014, "DU/2004/2681"⟩, ⟨1015, "DU/2002/1761"⟩, ⟨1015, "DU/1996/283"⟩, ⟨1018, "DU/2003/2199"⟩, ⟨1019, "DU/2006/625"⟩, ⟨1020, "DU/1999/428"⟩, ⟨1020, "DU/1997/443"⟩, ⟨1028, "DU/2005/908"⟩, ⟨1048, "DU/2004/2603"⟩, ⟨1049, "DU/2005/1221"⟩, ⟨1050, "DU/2004/1667"⟩, ⟨1051, "DU/2005/60"⟩, ⟨1056, "DU/2002/665"⟩, ⟨1062, "DU/2002/926"⟩, ⟨1062, "DU/2004/219"⟩, ⟨1062, "DU/1997/883"⟩, ⟨1063, "DU/2003/1548"⟩, ⟨1069, "DU/2004/353"⟩, ⟨1079, "DU/2005/1631"⟩, ⟨1079, "DU/1999/95"⟩, ⟨1094, "DU/2001/298"⟩, ⟨1099, "DU/2004/525"⟩, ⟨1104, "DU/2004/1641"⟩, ⟨1104, "DU/1999/802"⟩, ⟨1117, "DU/2005/1606"⟩, ⟨1118, "DU/2003/1505"⟩, ⟨1122, "DU/2004/1689"⟩, ⟨1122, "DU/2004/1808"⟩, ⟨1122, "DU/2005/1362"⟩, ⟨1124, "DU/2004/1712"⟩, ⟨1124, "DU/2001/298"⟩, ⟨1141, "DU/2006/696"⟩, ⟨1142, "DU/2003/1188"⟩, ⟨1145, "DU/2003/1175"⟩, ⟨1147, "DU/2004/1001"⟩, ⟨1150, "DU/2004/1800"⟩, ⟨1163, "DU/2005/2104"⟩, ⟨1163, "DU/2005/1420"⟩, ⟨1164, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_708

import PlLaw.Ext

/-! DU/2003/717: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_717
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/185" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2019/1696"⟩, ⟨31, "DU/2003/1612"⟩, ⟨35, "DU/2001/627"⟩, ⟨36, "DU/2001/627"⟩, ⟨38, "DU/1997/741"⟩, ⟨40, "DU/1989/163"⟩, ⟨49, "DU/1989/163"⟩, ⟨51, "DU/1997/741"⟩, ⟨64, "DU/2019/1696"⟩, ⟨66, "DU/2006/1658"⟩, ⟨69, "DU/1997/741"⟩, ⟨72, "DU/1991/444"⟩, ⟨73, "DU/2017/59"⟩, ⟨101, "DU/1991/131"⟩, ⟨110, "DU/2001/42"⟩, ⟨129, "DU/1983/173"⟩, ⟨151, "DU/2019/1696"⟩, ⟨161, "DU/2005/565"⟩, ⟨165, "DU/1984/24"⟩, ⟨173, "DU/2019/1696"⟩, ⟨222, "DU/1994/414"⟩, ⟨223, "DU/1994/414"⟩, ⟨238, "DU/2003/1568"⟩, ⟨250, "DU/2001/627"⟩, ⟨305, "DU/2010/489"⟩, ⟨305, "DU/1989/163"⟩, ⟨315, "DU/1989/163"⟩, ⟨316, "DU/2010/489"⟩, ⟨317, "DU/2010/489"⟩, ⟨321, "DU/1990/95"⟩, ⟨333, "DU/2011/981"⟩, ⟨335, "DU/2011/981"⟩, ⟨336, "DU/2001/627"⟩, ⟨336, "DU/2018/1089"⟩, ⟨346, "DU/2002/1112"⟩, ⟨387, "DU/1990/95"⟩, ⟨432, "DU/1999/412"⟩, ⟨440, "DU/2015/478"⟩, ⟨441, "DU/2024/1907"⟩, ⟨444, "DU/2010/489"⟩, ⟨461, "DU/2011/981"⟩, ⟨462, "DU/2001/627"⟩, ⟨487, "DU/2011/981"⟩, ⟨489, "DU/2018/1089"⟩, ⟨526, "DU/2003/1568"⟩, ⟨538, "DU/1960/168"⟩, ⟨538, "DU/2017/1566"⟩, ⟨552, "DU/2016/961"⟩, ⟨566, "DU/1989/163"⟩, ⟨567, "DU/2015/478"⟩, ⟨568, "DU/2010/675"⟩, ⟨571, "DU/1995/78"⟩, ⟨611, "DU/1989/163"⟩, ⟨614, "DU/2019/1696"⟩, ⟨614, "DU/2011/1243"⟩, ⟨630, "DU/1994/414"⟩, ⟨643, "DU/1991/24"⟩, ⟨643, "DU/2007/427"⟩, ⟨663, "DU/1997/741"⟩, ⟨665, "DU/2002/1112"⟩, ⟨720, "DU/1991/31"⟩, ⟨721, "DU/1991/31"⟩, ⟨724, "DU/1997/926"⟩, ⟨735, "DU/1960/168"⟩, ⟨779, "DU/2016/961"⟩, ⟨790, "DU/2009/100"⟩, ⟨790, "DU/1964/93"⟩, ⟨800, "DU/1990/95"⟩, ⟨812, "DU/1990/95"⟩, ⟨818, "DU/2015/1777"⟩, ⟨832, "DU/1997/602"⟩, ⟨840, "DU/1964/93"⟩, ⟨850, "DU/1997/741"⟩, ⟨852, "DU/2015/1777"⟩, ⟨857, "DU/2002/1270"⟩, ⟨859, "DU/1997/741"⟩, ⟨861, "DU/1997/741"⟩, ⟨864, "DU/1997/741"⟩, ⟨907, "DU/2004/880"⟩, ⟨909, "DU/2004/880"⟩, ⟨910, "DU/2004/880"⟩, ⟨914, "DU/2004/880"⟩, ⟨944, "DU/2001/627"⟩, ⟨952, "DU/2006/1658"⟩, ⟨989, "DU/2011/981"⟩, ⟨990, "DU/2011/981"⟩, ⟨1028, "DU/1994/414"⟩, ⟨1067, "DU/2008/1227"⟩, ⟨1069, "DU/1960/168"⟩, ⟨1071, "DU/1989/163"⟩, ⟨1071, "DU/1960/168"⟩, ⟨1074, "DU/1960/168"⟩, ⟨1076, "DU/1960/168"⟩, ⟨1077, "DU/1997/741"⟩, ⟨1083, "DU/2003/1568"⟩, ⟨1088, "DU/2011/981"⟩, ⟨1089, "DU/2011/981"⟩, ⟨1092, "DU/2011/981"⟩, ⟨1102, "DU/2017/1566"⟩, ⟨1103, "DU/2001/627"⟩, ⟨1104, "DU/2002/1112"⟩, ⟨1107, "DU/2018/1089"⟩, ⟨1108, "DU/1960/168"⟩, ⟨1110, "DU/2008/1227"⟩, ⟨1113, "DU/2017/1566"⟩, ⟨1131, "DU/1960/168"⟩, ⟨1132, "DU/1960/168"⟩, ⟨1158, "DU/2003/1568"⟩, ⟨1160, "DU/1989/163"⟩, ⟨1176, "DU/1994/414"⟩, ⟨1180, "DU/1994/414"⟩, ⟨1181, "DU/1994/414"⟩, ⟨1182, "DU/1994/414"⟩, ⟨1200, "DU/2015/1265"⟩, ⟨1215, "DU/2018/317"⟩, ⟨1220, "DU/2024/1907"⟩, ⟨1239, "DU/2015/1777"⟩, ⟨1254, "DU/1994/414"⟩, ⟨1255, "DU/2023/1597"⟩, ⟨1256, "DU/1994/414"⟩, ⟨1257, "DU/1994/414"⟩, ⟨1258, "DU/2023/1597"⟩, ⟨1266, "DU/1994/414"⟩, ⟨1269, "DU/1960/168"⟩, ⟨1270, "DU/1960/168"⟩, ⟨1272, "DU/2023/1597"⟩, ⟨1273, "DU/1960/168"⟩, ⟨1274, "DU/1960/168"⟩, ⟨1276, "DU/2023/1597"⟩, ⟨1285, "DU/2005/565"⟩, ⟨1292, "DU/1994/414"⟩, ⟨1294, "DU/1994/414"⟩, ⟨1295, "DU/1960/168"⟩, ⟨1299, "DU/2008/1227"⟩, ⟨1306, "DU/2010/489"⟩, ⟨1326, "DU/2010/489"⟩, ⟨1328, "DU/2010/489"⟩, ⟨1338, "DU/2015/1777"⟩, ⟨1340, "DU/2006/1658"⟩, ⟨1344, "DU/2015/1777"⟩, ⟨1353, "DU/2015/1777"⟩, ⟨1354, "DU/2006/1658"⟩, ⟨1355, "DU/2000/718"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨108, "DU/1984/185"⟩, ⟨109, "DU/1994/415"⟩, ⟨1394, "DU/1994/415"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_717

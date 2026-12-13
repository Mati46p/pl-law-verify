import PlLaw.Ext

/-! DU/2018/2245: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2245
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2009/1052" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/737" => .uchylony
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/1881" => .uchylony
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/1051" => .obowiazujacy
  | "DU/2017/1840" => .uchylony
  | "DU/2017/1920" => .uchylony
  | "DU/2017/1970" => .uchylony
  | "DU/2017/2067" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2117" => .uchylony
  | "DU/2017/2126" => .uchylony
  | "DU/2017/2200" => .uchylony
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2017/949" => .obowiazujacy
  | "DU/2017/978" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1036" => .uchylony
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/1155" => .uchylony
  | "DU/2018/1191" => .uchylony
  | "DU/2018/1202" => .uchylony
  | "DU/2018/1207" => .uchylony
  | "DU/2018/1265" => .uchylony
  | "DU/2018/1267" => .uchylony
  | "DU/2018/1269" => .uchylony
  | "DU/2018/1270" => .uchylony
  | "DU/2018/1276" => .obowiazujacy
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/1338" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1457" => .uchylony
  | "DU/2018/1459" => .uchylony
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1508" => .uchylony
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1530" => .uchylony
  | "DU/2018/1541" => .uchylony
  | "DU/2018/1542" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1608" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/181" => .uchylony
  | "DU/2018/1900" => .uchylony
  | "DU/2018/1954" => .uchylony
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2018/2067" => .uchylony
  | "DU/2018/2096" => .uchylony
  | "DU/2018/2136" => .obowiazujacy
  | "DU/2018/2142" => .uchylony
  | "DU/2018/2153" => .uchylony
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/2182" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/2242" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/441" => .uchylony
  | "DU/2018/508" => .uchylony
  | "DU/2018/514" => .uchylony
  | "DU/2018/616" => .uchylony
  | "DU/2018/62" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/663" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/917" => .uchylony
  | "DU/2018/927" => .obowiazujacy
  | "DU/2018/967" => .uchylony
  | "DU/2018/996" => .uchylony
  | "DU/2018/998" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1000"⟩, ⟨0, "DU/2018/1290"⟩, ⟨0, "DU/2018/1669"⟩, ⟨0, "DU/2017/59"⟩, ⟨253, "DU/2018/1560"⟩, ⟨253, "DU/2018/1669"⟩, ⟨253, "DU/1991/425"⟩, ⟨499, "DU/2018/1669"⟩, ⟨499, "DU/2018/2182"⟩, ⟨500, "DU/1974/141"⟩, ⟨508, "DU/2018/1669"⟩, ⟨508, "DU/1980/18"⟩, ⟨509, "DU/1982/19"⟩, ⟨557, "DU/1989/92"⟩, ⟨558, "DU/1990/179"⟩, ⟨559, "DU/1991/350"⟩, ⟨560, "DU/2009/1052"⟩, ⟨560, "DU/2017/59"⟩, ⟨570, "DU/1992/86"⟩, ⟨571, "DU/2009/1052"⟩, ⟨571, "DU/2017/59"⟩, ⟨578, "DU/2018/1293"⟩, ⟨578, "DU/2018/1669"⟩, ⟨578, "DU/1994/83"⟩, ⟨579, "DU/2018/1276"⟩, ⟨579, "DU/2018/1669"⟩, ⟨579, "DU/1994/414"⟩, ⟨580, "DU/2018/1669"⟩, ⟨580, "DU/1997/593"⟩, ⟨581, "DU/2018/650"⟩, ⟨581, "DU/2018/663"⟩, ⟨581, "DU/1997/724"⟩, ⟨582, "DU/1997/740"⟩, ⟨583, "DU/1998/1118"⟩, ⟨584, "DU/2001/1371"⟩, ⟨587, "DU/2002/676"⟩, ⟨588, "DU/2002/1674"⟩, ⟨589, "DU/2017/2361"⟩, ⟨589, "DU/2018/650"⟩, ⟨589, "DU/2018/927"⟩, ⟨589, "DU/2018/1338"⟩, ⟨589, "DU/2018/1629"⟩, ⟨589, "DU/2003/789"⟩, ⟨593, "DU/2003/1568"⟩, ⟨594, "DU/2003/1936"⟩, ⟨595, "DU/2018/2161"⟩, ⟨595, "DU/2018/2193"⟩, ⟨598, "DU/2018/1693"⟩, ⟨598, "DU/2018/2192"⟩, ⟨598, "DU/2004/593"⟩, ⟨624, "DU/2018/1669"⟩, ⟨624, "DU/2018/2136"⟩, ⟨624, "DU/2018/2227"⟩, ⟨624, "DU/2018/2242"⟩, ⟨624, "DU/2018/2244"⟩, ⟨624, "DU/2006/1225"⟩, ⟨625, "DU/2018/62"⟩, ⟨625, "DU/2018/1000"⟩, ⟨625, "DU/2018/1366"⟩, ⟨625, "DU/2018/1669"⟩, ⟨625, "DU/2018/1693"⟩, ⟨625, "DU/2009/1240"⟩, ⟨626, "DU/2018/1669"⟩, ⟨626, "DU/2010/523"⟩, ⟨627, "DU/2011/151"⟩, ⟨654, "DU/2011/814"⟩, ⟨705, "DU/2011/981"⟩, ⟨710, "DU/2018/1076"⟩, ⟨710, "DU/2018/1544"⟩, ⟨710, "DU/2011/887"⟩, ⟨713, "DU/2018/1137"⟩, ⟨713, "DU/2018/1669"⟩, ⟨713, "DU/2011/1368"⟩, ⟨714, "DU/2018/650"⟩, ⟨714, "DU/2015/222"⟩, ⟨715, "DU/2018/1669"⟩, ⟨715, "DU/2015/266"⟩, ⟨716, "DU/2018/1276"⟩, ⟨716, "DU/2018/1544"⟩, ⟨716, "DU/2018/1629"⟩, ⟨716, "DU/2018/1669"⟩, ⟨716, "DU/2015/478"⟩, ⟨717, "DU/2015/1569"⟩, ⟨724, "DU/2016/64"⟩, ⟨755, "DU/2016/1947"⟩, ⟨756, "DU/2017/60"⟩, ⟨756, "DU/2017/949"⟩, ⟨756, "DU/2017/2203"⟩, ⟨764, "DU/2018/2245"⟩, ⟨765, "DU/2018/2245"⟩, ⟨787, "DU/2017/819"⟩, ⟨790, "DU/2017/1051"⟩, ⟨791, "DU/2017/2203"⟩, ⟨877, "DU/2018/138"⟩, ⟨877, "DU/2018/650"⟩, ⟨877, "DU/2018/730"⟩, ⟨877, "DU/2018/1544"⟩, ⟨877, "DU/2018/1562"⟩, ⟨877, "DU/2018/1669"⟩, ⟨878, "DU/2018/1668"⟩, ⟨878, "DU/2018/2024"⟩, ⟨945, "DU/2018/62"⟩, ⟨945, "DU/2018/1000"⟩, ⟨945, "DU/2018/1366"⟩, ⟨945, "DU/2018/1669"⟩, ⟨945, "DU/2018/1693"⟩, ⟨945, "DU/2009/1240"⟩, ⟨952, "DU/2018/1608"⟩, ⟨952, "DU/1991/234"⟩, ⟨1209, "DU/1960/168"⟩, ⟨1284, "DU/1974/141"⟩, ⟨1285, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/996"⟩, ⟨253, "DU/2018/1457"⟩, ⟨499, "DU/2018/1459"⟩, ⟨499, "DU/1967/220"⟩, ⟨500, "DU/2018/917"⟩, ⟨508, "DU/2018/441"⟩, ⟨509, "DU/2018/967"⟩, ⟨557, "DU/2018/1267"⟩, ⟨558, "DU/2017/2067"⟩, ⟨559, "DU/2018/1509"⟩, ⟨570, "DU/2018/1036"⟩, ⟨578, "DU/2018/1191"⟩, ⟨579, "DU/2018/1202"⟩, ⟨579, "DU/2018/1496"⟩, ⟨580, "DU/2018/1155"⟩, ⟨581, "DU/2017/1840"⟩, ⟨582, "DU/2018/2142"⟩, ⟨583, "DU/2018/1270"⟩, ⟨584, "DU/2017/2200"⟩, ⟨587, "DU/2017/1920"⟩, ⟨588, "DU/2013/737"⟩, ⟨589, "DU/2017/2117"⟩, ⟨593, "DU/2018/2067"⟩, ⟨594, "DU/2017/1970"⟩, ⟨595, "DU/2018/1530"⟩, ⟨595, "DU/2003/1966"⟩, ⟨598, "DU/2018/1508"⟩, ⟨621, "DU/2018/1954"⟩, ⟨621, "DU/2004/1800"⟩, ⟨624, "DU/2018/1541"⟩, ⟨625, "DU/2017/2077"⟩, ⟨626, "DU/2018/1542"⟩, ⟨627, "DU/2017/978"⟩, ⟨654, "DU/2018/1900"⟩, ⟨705, "DU/2017/2126"⟩, ⟨710, "DU/2018/998"⟩, ⟨713, "DU/2018/181"⟩, ⟨714, "DU/2018/514"⟩, ⟨715, "DU/2018/1207"⟩, ⟨716, "DU/2018/1269"⟩, ⟨717, "DU/2018/616"⟩, ⟨724, "DU/2018/2153"⟩, ⟨755, "DU/2018/508"⟩, ⟨945, "DU/2017/2077"⟩, ⟨952, "DU/2015/1881"⟩, ⟨1209, "DU/2018/2096"⟩, ⟨1263, "DU/2018/1265"⟩, ⟨1263, "DU/2004/1001"⟩, ⟨1284, "DU/2018/917"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2245

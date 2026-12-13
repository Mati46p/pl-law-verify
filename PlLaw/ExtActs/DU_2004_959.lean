import PlLaw.Ext

/-! DU/2004/959: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_959
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1991/258" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/592" => .uchylony
  | "DU/1994/83" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/485" => .uchylony
  | "DU/1996/113" => .uchylony
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/435" => .uchylony
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/855" => .uchylony
  | "DU/2000/904" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1188" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/1352" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1384" => .uchylony
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/1409" => .uchylony
  | "DU/2001/1450" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/20" => .uchylony
  | "DU/2001/209" => .uchylony
  | "DU/2001/23" => .uchylony
  | "DU/2001/359" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/477" => .uchylony
  | "DU/2001/499" => .uchylony
  | "DU/2001/578" => .uchylony
  | "DU/2001/609" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/638" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/889" => .uchylony
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1063" => .uchylony
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1176" => .uchylony
  | "DU/2002/1180" => .uchylony
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1229" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1361" => .uchylony
  | "DU/2002/1385" => .uchylony
  | "DU/2002/1572" => .uchylony
  | "DU/2002/1671" => .uchylony
  | "DU/2002/2059" => .uchylony
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/556" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/675" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/694" => .uchylony
  | "DU/2002/84" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1002" => .uchylony
  | "DU/2003/1030" => .uchylony
  | "DU/2003/1112" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1323" => .uchylony
  | "DU/2003/1503" => .uchylony
  | "DU/2003/1504" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2003/1548" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/1651" => .obowiazujacy
  | "DU/2003/1652" => .obowiazujacy
  | "DU/2003/1663" => .obowiazujacy
  | "DU/2003/1864" => .obowiazujacy
  | "DU/2003/2016" => .uchylony
  | "DU/2003/2020" => .obowiazujacy
  | "DU/2003/2036" => .obowiazujacy
  | "DU/2003/2081" => .obowiazujacy
  | "DU/2003/2125" => .obowiazujacy
  | "DU/2003/2216" => .obowiazujacy
  | "DU/2003/2217" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2261" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/514" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2003/78" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/804" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/20" => .uchylony
  | "DU/2004/291" => .uchylony
  | "DU/2004/292" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/40" => .uchylony
  | "DU/2004/41" => .obowiazujacy
  | "DU/2004/465" => .uchylony
  | "DU/2004/525" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/577" => .obowiazujacy
  | "DU/2004/594" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/627" => .uchylony
  | "DU/2004/870" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2004/891" => .obowiazujacy
  | "DU/2004/892" => .uchylony
  | "DU/2004/94" => .uchylony
  | "DU/2004/97" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨1, "DU/1966/151"⟩, ⟨2, "DU/1974/141"⟩, ⟨3, "DU/1982/19"⟩, ⟨5, "DU/1991/31"⟩, ⟨7, "DU/2003/452"⟩, ⟨7, "DU/1991/351"⟩, ⟨8, "DU/1993/211"⟩, ⟨15, "DU/1994/83"⟩, ⟨16, "DU/1994/398"⟩, ⟨17, "DU/1994/591"⟩, ⟨22, "DU/1995/243"⟩, ⟨24, "DU/1996/622"⟩, ⟨25, "DU/1997/348"⟩, ⟨31, "DU/1997/628"⟩, ⟨33, "DU/2004/41"⟩, ⟨33, "DU/2004/881"⟩, ⟨33, "DU/2004/888"⟩, ⟨34, "DU/1997/769"⟩, ⟨38, "DU/2004/625"⟩, ⟨38, "DU/1997/724"⟩, ⟨39, "DU/1997/740"⟩, ⟨40, "DU/1997/776"⟩, ⟨49, "DU/1997/934"⟩, ⟨50, "DU/1997/939"⟩, ⟨53, "DU/1997/884"⟩, ⟨54, "DU/1997/943"⟩, ⟨57, "DU/1999/549"⟩, ⟨60, "DU/2000/718"⟩, ⟨60, "DU/2002/676"⟩, ⟨63, "DU/2000/948"⟩, ⟨67, "DU/2004/577"⟩, ⟨68, "DU/2001/18"⟩, ⟨72, "DU/2000/1314"⟩, ⟨72, "DU/2001/924"⟩, ⟨72, "DU/1964/296"⟩, ⟨73, "DU/2003/1652"⟩, ⟨73, "DU/2004/891"⟩, ⟨74, "DU/2000/1320"⟩, ⟨75, "DU/2000/1321"⟩, ⟨75, "DU/2002/676"⟩, ⟨78, "DU/2001/43"⟩, ⟨81, "DU/2001/44"⟩, ⟨112, "DU/2001/627"⟩, ⟨146, "DU/2003/78"⟩, ⟨147, "DU/2001/639"⟩, ⟨167, "DU/2001/747"⟩, ⟨168, "DU/2001/761"⟩, ⟨169, "DU/2002/676"⟩, ⟨169, "DU/2002/1007"⟩, ⟨169, "DU/2003/2036"⟩, ⟨176, "DU/2001/811"⟩, ⟨198, "DU/2001/1402"⟩, ⟨202, "DU/2001/1351"⟩, ⟨202, "DU/2003/535"⟩, ⟨202, "DU/2003/2216"⟩, ⟨202, "DU/2004/594"⟩, ⟨203, "DU/2001/1371"⟩, ⟨232, "DU/2002/556"⟩, ⟨233, "DU/2003/1176"⟩, ⟨241, "DU/2003/1864"⟩, ⟨252, "DU/2002/1112"⟩, ⟨252, "DU/2003/2036"⟩, ⟨252, "DU/2004/535"⟩, ⟨356, "DU/2002/1068"⟩, ⟨357, "DU/2002/1069"⟩, ⟨366, "DU/2002/1204"⟩, ⟨383, "DU/2002/1360"⟩, ⟨385, "DU/2004/870"⟩, ⟨388, "DU/2002/1662"⟩, ⟨404, "DU/2003/535"⟩, ⟨404, "DU/2003/2125"⟩, ⟨404, "DU/2004/870"⟩, ⟨422, "DU/2003/844"⟩, ⟨422, "DU/2003/2081"⟩, ⟨423, "DU/2003/789"⟩, ⟨427, "DU/2004/870"⟩, ⟨456, "DU/2003/1152"⟩, ⟨456, "DU/2004/225"⟩, ⟨466, "DU/2003/1153"⟩, ⟨466, "DU/2003/1651"⟩, ⟨466, "DU/2004/891"⟩, ⟨478, "DU/2003/1176"⟩, ⟨518, "DU/2003/1268"⟩, ⟨519, "DU/2003/1608"⟩, ⟨520, "DU/2003/1568"⟩, ⟨521, "DU/2003/1663"⟩, ⟨522, "DU/2003/1864"⟩, ⟨530, "DU/2003/2020"⟩, ⟨570, "DU/2003/2221"⟩, ⟨570, "DU/2004/386"⟩, ⟨616, "DU/2001/1371"⟩, ⟨624, "DU/2002/1271"⟩, ⟨624, "DU/2003/2261"⟩, ⟨625, "DU/2002/1271"⟩, ⟨625, "DU/2003/2261"⟩, ⟨626, "DU/2002/365"⟩, ⟨626, "DU/2002/1271"⟩, ⟨626, "DU/2003/2261"⟩, ⟨627, "DU/2003/2261"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2002/968"⟩, ⟨2, "DU/1998/94"⟩, ⟨3, "DU/2003/1112"⟩, ⟨4, "DU/1990/385"⟩, ⟨5, "DU/2002/84"⟩, ⟨6, "DU/1991/258"⟩, ⟨7, "DU/2002/1229"⟩, ⟨8, "DU/2003/1503"⟩, ⟨9, "DU/1994/2"⟩, ⟨10, "DU/1994/96"⟩, ⟨15, "DU/2000/904"⟩, ⟨16, "DU/2001/609"⟩, ⟨17, "DU/2002/694"⟩, ⟨18, "DU/2001/359"⟩, ⟨18, "DU/1994/592"⟩, ⟨19, "DU/2003/514"⟩, ⟨19, "DU/1995/1"⟩, ⟨23, "DU/2001/889"⟩, ⟨23, "DU/1996/113"⟩, ⟨25, "DU/2003/1504"⟩, ⟨31, "DU/2004/20"⟩, ⟨32, "DU/1997/590"⟩, ⟨33, "DU/2003/2016"⟩, ⟨34, "DU/2001/209"⟩, ⟨37, "DU/2002/447"⟩, ⟨37, "DU/1997/754"⟩, ⟨38, "DU/2003/1002"⟩, ⟨50, "DU/2002/665"⟩, ⟨53, "DU/2001/578"⟩, ⟨54, "DU/2003/1548"⟩, ⟨57, "DU/2004/525"⟩, ⟨58, "DU/2000/271"⟩, ⟨59, "DU/2000/855"⟩, ⟨60, "DU/2001/499"⟩, ⟨60, "DU/2002/984"⟩, ⟨60, "DU/2003/595"⟩, ⟨64, "DU/2000/960"⟩, ⟨67, "DU/2003/1505"⟩, ⟨69, "DU/2001/20"⟩, ⟨73, "DU/2003/804"⟩, ⟨73, "DU/2000/1319"⟩, ⟨91, "DU/2001/84"⟩, ⟨99, "DU/2001/954"⟩, ⟨116, "DU/2001/628"⟩, ⟨120, "DU/2001/634"⟩, ⟨146, "DU/2001/638"⟩, ⟨146, "DU/2004/97"⟩, ⟨167, "DU/2002/984"⟩, ⟨169, "DU/2001/679"⟩, ⟨183, "DU/2001/1050"⟩, ⟨186, "DU/2001/1229"⟩, ⟨192, "DU/2001/1081"⟩, ⟨192, "DU/2003/1030"⟩, ⟨193, "DU/2001/1083"⟩, ⟨225, "DU/2001/1384"⟩, ⟨228, "DU/2001/1409"⟩, ⟨228, "DU/2004/465"⟩, ⟨229, "DU/2001/1450"⟩, ⟨233, "DU/2002/675"⟩, ⟨241, "DU/2002/655"⟩, ⟨369, "DU/2002/1176"⟩, ⟨372, "DU/2002/1180"⟩, ⟨372, "DU/2003/1175"⟩, ⟨384, "DU/2002/1361"⟩, ⟨385, "DU/2002/1385"⟩, ⟨391, "DU/2002/1671"⟩, ⟨392, "DU/2002/2059"⟩, ⟨392, "DU/2004/40"⟩, ⟨401, "DU/2003/391"⟩, ⟨422, "DU/2003/2217"⟩, ⟨427, "DU/2003/1151"⟩, ⟨467, "DU/2003/1154"⟩, ⟨472, "DU/2003/1188"⟩, ⟨472, "DU/2004/627"⟩, ⟨473, "DU/2003/1323"⟩, ⟨473, "DU/2004/177"⟩, ⟨474, "DU/2003/1175"⟩, ⟨479, "DU/2003/1299"⟩, ⟨522, "DU/2004/892"⟩, ⟨531, "DU/2004/94"⟩, ⟨598, "DU/2004/291"⟩, ⟨611, "DU/2004/292"⟩, ⟨614, "DU/2004/177"⟩, ⟨622, "DU/1995/485"⟩, ⟨622, "DU/1999/435"⟩, ⟨623, "DU/2001/23"⟩, ⟨624, "DU/2001/477"⟩, ⟨624, "DU/2001/1352"⟩, ⟨624, "DU/2002/1063"⟩, ⟨624, "DU/2002/1572"⟩, ⟨625, "DU/2001/1188"⟩, ⟨625, "DU/2002/1063"⟩, ⟨625, "DU/2002/1572"⟩, ⟨626, "DU/2001/1352"⟩, ⟨626, "DU/2002/1063"⟩, ⟨627, "DU/2002/1063"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_959

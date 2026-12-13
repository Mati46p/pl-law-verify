import PlLaw.Ext

/-! DU/2001/1353: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1353
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1963/114" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1978/130" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/16" => .uchylony
  | "DU/1992/17" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/165" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/495" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/680" => .uchylony
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/886" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1216" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/500" => .uchylony
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1092" => .uchylony
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/462" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/649" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1068" => .obowiazujacy
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1087" => .uchylony
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1298" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/23" => .uchylony
  | "DU/2001/247" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/465" => .obowiazujacy
  | "DU/2001/474" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/506" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/610" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/635" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/809" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/925" => .uchylony
  | "DU/2001/953" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨171, "DU/2000/136"⟩, ⟨171, "DU/2000/580"⟩, ⟨171, "DU/2001/474"⟩, ⟨171, "DU/2001/509"⟩, ⟨176, "DU/2000/136"⟩, ⟨176, "DU/2000/462"⟩, ⟨176, "DU/2001/1189"⟩, ⟨371, "DU/1997/753"⟩, ⟨372, "DU/1964/296"⟩, ⟨372, "DU/1965/113"⟩, ⟨372, "DU/1975/234"⟩, ⟨372, "DU/1982/82"⟩, ⟨372, "DU/1982/210"⟩, ⟨372, "DU/1983/33"⟩, ⟨372, "DU/1985/86"⟩, ⟨372, "DU/1987/123"⟩, ⟨372, "DU/1990/198"⟩, ⟨372, "DU/1990/306"⟩, ⟨372, "DU/1990/318"⟩, ⟨372, "DU/1991/24"⟩, ⟨372, "DU/1991/92"⟩, ⟨372, "DU/1991/496"⟩, ⟨372, "DU/1993/53"⟩, ⟨372, "DU/1995/417"⟩, ⟨372, "DU/1996/110"⟩, ⟨372, "DU/1996/189"⟩, ⟨372, "DU/1996/350"⟩, ⟨372, "DU/1996/703"⟩, ⟨372, "DU/1997/270"⟩, ⟨372, "DU/1997/348"⟩, ⟨372, "DU/1997/471"⟩, ⟨372, "DU/1997/752"⟩, ⟨372, "DU/1997/769"⟩, ⟨372, "DU/1997/934"⟩, ⟨372, "DU/1997/940"⟩, ⟨372, "DU/1998/668"⟩, ⟨372, "DU/1998/757"⟩, ⟨372, "DU/1999/532"⟩, ⟨372, "DU/2000/269"⟩, ⟨372, "DU/2000/552"⟩, ⟨372, "DU/2000/665"⟩, ⟨372, "DU/2000/1037"⟩, ⟨372, "DU/2000/1314"⟩, ⟨372, "DU/2001/27"⟩, ⟨372, "DU/2001/508"⟩, ⟨372, "DU/2001/635"⟩, ⟨372, "DU/2001/1069"⟩, ⟨372, "DU/2001/1070"⟩, ⟨378, "DU/1992/78"⟩, ⟨378, "DU/1993/127"⟩, ⟨378, "DU/1995/426"⟩, ⟨378, "DU/1996/189"⟩, ⟨378, "DU/1996/680"⟩, ⟨378, "DU/1997/926"⟩, ⟨378, "DU/1997/943"⟩, ⟨378, "DU/1998/1126"⟩, ⟨378, "DU/2000/1193"⟩, ⟨378, "DU/2000/1268"⟩, ⟨378, "DU/2000/1315"⟩, ⟨378, "DU/2001/809"⟩, ⟨378, "DU/2001/1068"⟩, ⟨378, "DU/1966/151"⟩, ⟨384, "DU/1992/174"⟩, ⟨384, "DU/1992/254"⟩, ⟨384, "DU/1996/56"⟩, ⟨384, "DU/1996/496"⟩, ⟨384, "DU/1997/31"⟩, ⟨384, "DU/1997/554"⟩, ⟨384, "DU/1997/770"⟩, ⟨384, "DU/1998/961"⟩, ⟨384, "DU/2000/136"⟩, ⟨384, "DU/2001/506"⟩, ⟨384, "DU/2001/877"⟩, ⟨384, "DU/2001/961"⟩, ⟨384, "DU/2001/1189"⟩, ⟨384, "DU/2001/1194"⟩, ⟨387, "DU/1978/130"⟩, ⟨387, "DU/1998/1126"⟩, ⟨387, "DU/2000/136"⟩, ⟨387, "DU/2000/1268"⟩, ⟨388, "DU/1982/230"⟩, ⟨388, "DU/1984/184"⟩, ⟨388, "DU/1987/180"⟩, ⟨388, "DU/1989/192"⟩, ⟨388, "DU/1990/198"⟩, ⟨388, "DU/1990/431"⟩, ⟨388, "DU/1991/419"⟩, ⟨388, "DU/1993/184"⟩, ⟨388, "DU/1996/593"⟩, ⟨388, "DU/1997/554"⟩, ⟨388, "DU/1997/732"⟩, ⟨388, "DU/1997/770"⟩, ⟨388, "DU/1998/668"⟩, ⟨388, "DU/2000/136"⟩, ⟨388, "DU/2000/1268"⟩, ⟨388, "DU/2001/610"⟩, ⟨396, "DU/2001/465"⟩, ⟨396, "DU/2001/877"⟩, ⟨396, "DU/2001/1084"⟩, ⟨396, "DU/2001/1149"⟩, ⟨396, "DU/2001/1189"⟩, ⟨396, "DU/1990/179"⟩, ⟨397, "DU/1996/56"⟩, ⟨397, "DU/1996/474"⟩, ⟨397, "DU/1997/770"⟩, ⟨400, "DU/1999/931"⟩, ⟨400, "DU/2000/1103"⟩, ⟨400, "DU/2001/877"⟩, ⟨400, "DU/2001/1189"⟩, ⟨401, "DU/1997/602"⟩, ⟨401, "DU/1997/779"⟩, ⟨401, "DU/1997/1086"⟩, ⟨401, "DU/1998/668"⟩, ⟨401, "DU/1998/872"⟩, ⟨401, "DU/1999/1216"⟩, ⟨401, "DU/2000/136"⟩, ⟨401, "DU/2000/483"⟩, ⟨401, "DU/2000/649"⟩, ⟨401, "DU/2001/1149"⟩, ⟨401, "DU/2001/1189"⟩, ⟨401, "DU/2001/1194"⟩, ⟨413, "DU/1997/740"⟩, ⟨413, "DU/2000/357"⟩, ⟨414, "DU/2000/136"⟩, ⟨414, "DU/2000/718"⟩, ⟨414, "DU/2000/816"⟩, ⟨414, "DU/2000/1158"⟩, ⟨414, "DU/2000/1314"⟩, ⟨414, "DU/2001/18"⟩, ⟨414, "DU/2001/43"⟩, ⟨414, "DU/2001/761"⟩, ⟨414, "DU/2001/811"⟩, ⟨414, "DU/2001/1116"⟩, ⟨414, "DU/1997/943"⟩, ⟨415, "DU/2000/136"⟩, ⟨415, "DU/2000/462"⟩, ⟨415, "DU/2001/1189"⟩, ⟨422, "DU/2001/1071"⟩, ⟨422, "DU/1982/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨171, "DU/1997/883"⟩, ⟨171, "DU/2000/1216"⟩, ⟨171, "DU/2001/1087"⟩, ⟨176, "DU/1999/95"⟩, ⟨176, "DU/2001/247"⟩, ⟨176, "DU/2001/298"⟩, ⟨176, "DU/2001/580"⟩, ⟨371, "DU/1992/17"⟩, ⟨371, "DU/1997/944"⟩, ⟨371, "DU/2001/925"⟩, ⟨371, "DU/1963/114"⟩, ⟨372, "DU/1974/157"⟩, ⟨372, "DU/1974/231"⟩, ⟨372, "DU/1984/241"⟩, ⟨372, "DU/1988/324"⟩, ⟨372, "DU/1989/21"⟩, ⟨372, "DU/1989/175"⟩, ⟨372, "DU/1990/88"⟩, ⟨372, "DU/1990/464"⟩, ⟨372, "DU/1994/509"⟩, ⟨372, "DU/1997/643"⟩, ⟨372, "DU/1997/882"⟩, ⟨372, "DU/1997/944"⟩, ⟨372, "DU/2000/852"⟩, ⟨372, "DU/2000/1191"⟩, ⟨372, "DU/2000/1319"⟩, ⟨378, "DU/1991/161"⟩, ⟨384, "DU/1992/16"⟩, ⟨384, "DU/1994/165"⟩, ⟨384, "DU/1996/44"⟩, ⟨384, "DU/1997/153"⟩, ⟨384, "DU/1997/495"⟩, ⟨384, "DU/1997/944"⟩, ⟨384, "DU/1998/1114"⟩, ⟨384, "DU/1999/500"⟩, ⟨384, "DU/2000/1156"⟩, ⟨384, "DU/2001/925"⟩, ⟨384, "DU/1967/220"⟩, ⟨388, "DU/1991/321"⟩, ⟨396, "DU/2000/1092"⟩, ⟨397, "DU/1997/944"⟩, ⟨397, "DU/1999/95"⟩, ⟨400, "DU/1997/449"⟩, ⟨400, "DU/1998/886"⟩, ⟨400, "DU/1999/483"⟩, ⟨400, "DU/1999/1178"⟩, ⟨401, "DU/2001/298"⟩, ⟨404, "DU/2001/1298"⟩, ⟨404, "DU/1997/680"⟩, ⟨413, "DU/1999/95"⟩, ⟨413, "DU/2001/23"⟩, ⟨413, "DU/2001/298"⟩, ⟨414, "DU/1999/928"⟩, ⟨414, "DU/2000/489"⟩, ⟨414, "DU/2000/550"⟩, ⟨414, "DU/2000/852"⟩, ⟨414, "DU/2001/475"⟩, ⟨414, "DU/2001/634"⟩, ⟨414, "DU/2001/954"⟩, ⟨414, "DU/2001/1207"⟩, ⟨414, "DU/2001/1229"⟩, ⟨415, "DU/1999/95"⟩, ⟨415, "DU/2001/247"⟩, ⟨415, "DU/2001/298"⟩, ⟨415, "DU/2001/580"⟩, ⟨422, "DU/2001/953"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1353

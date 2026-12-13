import PlLaw.Ext

/-! DU/2001/1368: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1368
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/230" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1980/6" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/201" => .uchylony
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/139" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/183" => .uchylony
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/299" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/885" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/991" => .uchylony
  | "DU/2001/1068" => .obowiazujacy
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1197" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1361" => .uchylony
  | "DU/2001/166" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/610" => .obowiazujacy
  | "DU/2001/635" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/802" => .uchylony
  | "DU/2001/809" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/972" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/78"⟩, ⟨0, "DU/1993/127"⟩, ⟨0, "DU/1995/426"⟩, ⟨0, "DU/1996/189"⟩, ⟨0, "DU/1996/680"⟩, ⟨0, "DU/1997/926"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/1126"⟩, ⟨0, "DU/2000/1193"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2000/1315"⟩, ⟨0, "DU/2001/809"⟩, ⟨0, "DU/2001/1068"⟩, ⟨0, "DU/2001/1353"⟩, ⟨0, "DU/1966/151"⟩, ⟨128, "DU/1964/296"⟩, ⟨128, "DU/1965/113"⟩, ⟨128, "DU/1975/234"⟩, ⟨128, "DU/1982/82"⟩, ⟨128, "DU/1982/210"⟩, ⟨128, "DU/1983/33"⟩, ⟨128, "DU/1985/86"⟩, ⟨128, "DU/1987/123"⟩, ⟨128, "DU/1990/198"⟩, ⟨128, "DU/1990/306"⟩, ⟨128, "DU/1990/318"⟩, ⟨128, "DU/1991/24"⟩, ⟨128, "DU/1991/92"⟩, ⟨128, "DU/1991/496"⟩, ⟨128, "DU/1993/53"⟩, ⟨128, "DU/1995/417"⟩, ⟨128, "DU/1996/110"⟩, ⟨128, "DU/1996/189"⟩, ⟨128, "DU/1996/350"⟩, ⟨128, "DU/1996/703"⟩, ⟨128, "DU/1997/270"⟩, ⟨128, "DU/1997/348"⟩, ⟨128, "DU/1997/471"⟩, ⟨128, "DU/1997/752"⟩, ⟨128, "DU/1997/769"⟩, ⟨128, "DU/1997/934"⟩, ⟨128, "DU/1997/940"⟩, ⟨128, "DU/1998/668"⟩, ⟨128, "DU/1998/757"⟩, ⟨128, "DU/1999/532"⟩, ⟨128, "DU/2000/269"⟩, ⟨128, "DU/2000/552"⟩, ⟨128, "DU/2000/665"⟩, ⟨128, "DU/2000/1037"⟩, ⟨128, "DU/2000/1314"⟩, ⟨128, "DU/2001/27"⟩, ⟨128, "DU/2001/508"⟩, ⟨128, "DU/2001/635"⟩, ⟨128, "DU/2001/1069"⟩, ⟨128, "DU/2001/1070"⟩, ⟨128, "DU/2001/1353"⟩, ⟨136, "DU/1989/192"⟩, ⟨136, "DU/1990/198"⟩, ⟨136, "DU/1991/131"⟩, ⟨136, "DU/1991/335"⟩, ⟨136, "DU/1995/243"⟩, ⟨136, "DU/1996/496"⟩, ⟨136, "DU/1997/554"⟩, ⟨136, "DU/1998/668"⟩, ⟨136, "DU/2000/136"⟩, ⟨136, "DU/2000/1268"⟩, ⟨136, "DU/2001/43"⟩, ⟨136, "DU/2001/747"⟩, ⟨136, "DU/2001/1085"⟩, ⟨137, "DU/1982/147"⟩, ⟨141, "DU/1982/230"⟩, ⟨141, "DU/1984/184"⟩, ⟨141, "DU/1987/180"⟩, ⟨141, "DU/1989/192"⟩, ⟨141, "DU/1990/198"⟩, ⟨141, "DU/1990/431"⟩, ⟨141, "DU/1991/419"⟩, ⟨141, "DU/1993/184"⟩, ⟨141, "DU/1996/593"⟩, ⟨141, "DU/1997/554"⟩, ⟨141, "DU/1997/732"⟩, ⟨141, "DU/1997/770"⟩, ⟨141, "DU/1998/668"⟩, ⟨141, "DU/2000/136"⟩, ⟨141, "DU/2000/1268"⟩, ⟨141, "DU/2001/610"⟩, ⟨141, "DU/2001/1353"⟩, ⟨142, "DU/1995/243"⟩, ⟨142, "DU/2001/1197"⟩, ⟨143, "DU/1995/433"⟩, ⟨143, "DU/1996/496"⟩, ⟨143, "DU/1997/31"⟩, ⟨143, "DU/1997/506"⟩, ⟨143, "DU/1997/678"⟩, ⟨143, "DU/1998/668"⟩, ⟨143, "DU/1999/964"⟩, ⟨143, "DU/1999/1063"⟩, ⟨143, "DU/2000/70"⟩, ⟨143, "DU/2001/24"⟩, ⟨143, "DU/2001/877"⟩, ⟨143, "DU/2001/1085"⟩, ⟨144, "DU/2001/972"⟩, ⟨144, "DU/2001/1189"⟩, ⟨145, "DU/1997/776"⟩, ⟨145, "DU/1997/1082"⟩, ⟨145, "DU/1998/628"⟩, ⟨145, "DU/1998/668"⟩, ⟨145, "DU/1998/887"⟩, ⟨145, "DU/1998/1019"⟩, ⟨145, "DU/1998/1118"⟩, ⟨145, "DU/1999/486"⟩, ⟨145, "DU/1999/1001"⟩, ⟨145, "DU/1999/1101"⟩, ⟨145, "DU/1999/1280"⟩, ⟨145, "DU/2000/1249"⟩, ⟨145, "DU/2001/459"⟩, ⟨146, "DU/1997/926"⟩, ⟨146, "DU/1997/1083"⟩, ⟨146, "DU/1998/668"⟩, ⟨146, "DU/1999/1062"⟩, ⟨146, "DU/2000/1037"⟩, ⟨146, "DU/2000/1268"⟩, ⟨146, "DU/2000/1315"⟩, ⟨146, "DU/2001/166"⟩, ⟨146, "DU/2001/459"⟩, ⟨146, "DU/2001/1189"⟩, ⟨150, "DU/1999/360"⟩, ⟨150, "DU/1999/778"⟩, ⟨150, "DU/1999/1255"⟩, ⟨150, "DU/2000/69"⟩, ⟨150, "DU/2000/136"⟩, ⟨150, "DU/2000/1041"⟩, ⟨150, "DU/2000/1315"⟩, ⟨150, "DU/2001/497"⟩, ⟨150, "DU/2001/961"⟩, ⟨150, "DU/2001/1070"⟩, ⟨150, "DU/2001/1116"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/161"⟩, ⟨128, "DU/1974/157"⟩, ⟨128, "DU/1974/231"⟩, ⟨128, "DU/1984/241"⟩, ⟨128, "DU/1988/324"⟩, ⟨128, "DU/1989/21"⟩, ⟨128, "DU/1989/175"⟩, ⟨128, "DU/1990/88"⟩, ⟨128, "DU/1990/464"⟩, ⟨128, "DU/1994/509"⟩, ⟨128, "DU/1997/643"⟩, ⟨128, "DU/1997/882"⟩, ⟨128, "DU/1997/944"⟩, ⟨128, "DU/2000/852"⟩, ⟨128, "DU/2000/1191"⟩, ⟨128, "DU/2000/1319"⟩, ⟨136, "DU/1974/230"⟩, ⟨136, "DU/1980/6"⟩, ⟨136, "DU/1983/201"⟩, ⟨136, "DU/1989/139"⟩, ⟨136, "DU/1990/222"⟩, ⟨136, "DU/1993/183"⟩, ⟨136, "DU/1994/96"⟩, ⟨136, "DU/1997/299"⟩, ⟨136, "DU/1997/885"⟩, ⟨136, "DU/2000/991"⟩, ⟨136, "DU/2000/1157"⟩, ⟨137, "DU/2001/1361"⟩, ⟨141, "DU/1991/321"⟩, ⟨142, "DU/2000/1156"⟩, ⟨143, "DU/2000/550"⟩, ⟨144, "DU/2001/802"⟩, ⟨144, "DU/1997/117"⟩, ⟨145, "DU/2000/550"⟩, ⟨145, "DU/2001/1080"⟩, ⟨146, "DU/1999/95"⟩, ⟨146, "DU/2000/1216"⟩, ⟨146, "DU/2001/475"⟩, ⟨150, "DU/1998/1014"⟩, ⟨150, "DU/1999/485"⟩, ⟨150, "DU/2000/550"⟩, ⟨150, "DU/2000/1251"⟩, ⟨150, "DU/2001/499"⟩, ⟨150, "DU/2001/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1368

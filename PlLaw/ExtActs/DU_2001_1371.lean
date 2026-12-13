import PlLaw.Ext

/-! DU/2001/1371: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1371
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/272" => .obowiazujacy
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/475" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1997/1045" => .uchylony
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/1999/1043" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1216" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/310" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/963" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/601" => .uchylony
  | "DU/2000/649" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/838" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1068" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1087" => .uchylony
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1197" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/474" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/809" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/953" => .uchylony
  | "DU/2001/954" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨409, "DU/1997/602"⟩, ⟨409, "DU/1997/779"⟩, ⟨409, "DU/1997/1086"⟩, ⟨409, "DU/1998/668"⟩, ⟨409, "DU/1998/872"⟩, ⟨409, "DU/1999/1216"⟩, ⟨409, "DU/2000/136"⟩, ⟨409, "DU/2000/483"⟩, ⟨409, "DU/2000/649"⟩, ⟨409, "DU/2001/1149"⟩, ⟨409, "DU/2001/1189"⟩, ⟨409, "DU/2001/1194"⟩, ⟨409, "DU/2001/1353"⟩, ⟨418, "DU/1960/168"⟩, ⟨529, "DU/1960/168"⟩, ⟨554, "DU/1999/778"⟩, ⟨554, "DU/1999/1255"⟩, ⟨554, "DU/2001/1116"⟩, ⟨554, "DU/2001/1194"⟩, ⟨556, "DU/2001/1071"⟩, ⟨556, "DU/2001/1353"⟩, ⟨556, "DU/1982/214"⟩, ⟨566, "DU/2000/136"⟩, ⟨566, "DU/2000/580"⟩, ⟨566, "DU/2001/474"⟩, ⟨566, "DU/2001/509"⟩, ⟨650, "DU/1992/78"⟩, ⟨650, "DU/1993/127"⟩, ⟨650, "DU/1995/426"⟩, ⟨650, "DU/1996/189"⟩, ⟨650, "DU/1996/680"⟩, ⟨650, "DU/1997/926"⟩, ⟨650, "DU/1997/943"⟩, ⟨650, "DU/1998/1126"⟩, ⟨650, "DU/2000/1193"⟩, ⟨650, "DU/2000/1268"⟩, ⟨650, "DU/2000/1315"⟩, ⟨650, "DU/2001/809"⟩, ⟨650, "DU/2001/1068"⟩, ⟨650, "DU/2001/1353"⟩, ⟨650, "DU/2001/1368"⟩, ⟨650, "DU/1966/151"⟩, ⟨651, "DU/2000/958"⟩, ⟨651, "DU/2000/1193"⟩, ⟨651, "DU/2001/509"⟩, ⟨651, "DU/2001/1115"⟩, ⟨653, "DU/1971/114"⟩, ⟨653, "DU/1982/125"⟩, ⟨653, "DU/1983/203"⟩, ⟨653, "DU/1985/60"⟩, ⟨653, "DU/1985/100"⟩, ⟨653, "DU/1986/193"⟩, ⟨653, "DU/1988/135"⟩, ⟨653, "DU/1989/180"⟩, ⟨653, "DU/1990/422"⟩, ⟨653, "DU/1992/101"⟩, ⟨653, "DU/1994/600"⟩, ⟨653, "DU/1995/29"⟩, ⟨653, "DU/1995/310"⟩, ⟨653, "DU/1995/475"⟩, ⟨653, "DU/1997/349"⟩, ⟨653, "DU/1997/539"⟩, ⟨653, "DU/1997/602"⟩, ⟨653, "DU/1997/661"⟩, ⟨653, "DU/1997/724"⟩, ⟨653, "DU/1997/779"⟩, ⟨653, "DU/1997/884"⟩, ⟨653, "DU/1998/717"⟩, ⟨653, "DU/1999/931"⟩, ⟨653, "DU/2000/1228"⟩, ⟨653, "DU/2001/1149"⟩, ⟨654, "DU/1984/272"⟩, ⟨657, "DU/2000/958"⟩, ⟨657, "DU/1985/60"⟩, ⟨668, "DU/1991/31"⟩, ⟨668, "DU/1991/444"⟩, ⟨668, "DU/1992/86"⟩, ⟨668, "DU/1994/600"⟩, ⟨668, "DU/1996/409"⟩, ⟨668, "DU/1996/704"⟩, ⟨668, "DU/1997/24"⟩, ⟨668, "DU/1997/689"⟩, ⟨668, "DU/1997/770"⟩, ⟨668, "DU/1998/668"⟩, ⟨668, "DU/1998/1058"⟩, ⟨668, "DU/2000/983"⟩, ⟨668, "DU/2000/1041"⟩, ⟨668, "DU/2000/1315"⟩, ⟨668, "DU/2001/1197"⟩, ⟨671, "DU/1997/602"⟩, ⟨671, "DU/1997/779"⟩, ⟨671, "DU/1997/1086"⟩, ⟨671, "DU/1998/668"⟩, ⟨671, "DU/1998/872"⟩, ⟨671, "DU/1999/1216"⟩, ⟨671, "DU/2000/136"⟩, ⟨671, "DU/2000/483"⟩, ⟨671, "DU/2000/649"⟩, ⟨671, "DU/2001/1149"⟩, ⟨671, "DU/2001/1189"⟩, ⟨671, "DU/2001/1194"⟩, ⟨671, "DU/2001/1353"⟩, ⟨681, "DU/2000/136"⟩, ⟨681, "DU/2000/718"⟩, ⟨681, "DU/2000/816"⟩, ⟨681, "DU/2000/1158"⟩, ⟨681, "DU/2000/1314"⟩, ⟨681, "DU/2001/18"⟩, ⟨681, "DU/2001/43"⟩, ⟨681, "DU/2001/761"⟩, ⟨681, "DU/2001/811"⟩, ⟨681, "DU/2001/1116"⟩, ⟨681, "DU/2001/1353"⟩, ⟨681, "DU/1997/943"⟩, ⟨702, "DU/2000/1268"⟩, ⟨703, "DU/1998/668"⟩, ⟨703, "DU/2000/136"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨409, "DU/2001/298"⟩, ⟨554, "DU/1999/483"⟩, ⟨556, "DU/2001/953"⟩, ⟨566, "DU/1997/883"⟩, ⟨566, "DU/2000/1216"⟩, ⟨566, "DU/2001/1087"⟩, ⟨650, "DU/1991/161"⟩, ⟨651, "DU/1999/1178"⟩, ⟨651, "DU/2001/679"⟩, ⟨653, "DU/1981/124"⟩, ⟨653, "DU/1983/35"⟩, ⟨653, "DU/1984/275"⟩, ⟨653, "DU/1988/324"⟩, ⟨653, "DU/1990/297"⟩, ⟨653, "DU/1990/504"⟩, ⟨653, "DU/1991/332"⟩, ⟨653, "DU/1991/408"⟩, ⟨653, "DU/1997/369"⟩, ⟨653, "DU/1997/677"⟩, ⟨653, "DU/1997/942"⟩, ⟨653, "DU/1999/1178"⟩, ⟨653, "DU/2000/271"⟩, ⟨653, "DU/2000/852"⟩, ⟨653, "DU/2000/855"⟩, ⟨653, "DU/2001/1081"⟩, ⟨654, "DU/2000/601"⟩, ⟨657, "DU/2000/838"⟩, ⟨668, "DU/1997/780"⟩, ⟨668, "DU/1998/983"⟩, ⟨671, "DU/2001/298"⟩, ⟨681, "DU/1999/928"⟩, ⟨681, "DU/2000/489"⟩, ⟨681, "DU/2000/550"⟩, ⟨681, "DU/2000/852"⟩, ⟨681, "DU/2001/475"⟩, ⟨681, "DU/2001/634"⟩, ⟨681, "DU/2001/954"⟩, ⟨681, "DU/2001/1207"⟩, ⟨681, "DU/2001/1229"⟩, ⟨702, "DU/1997/677"⟩, ⟨702, "DU/1999/310"⟩, ⟨703, "DU/1997/942"⟩, ⟨703, "DU/1997/1045"⟩, ⟨703, "DU/1999/963"⟩, ⟨703, "DU/1999/1043"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1371

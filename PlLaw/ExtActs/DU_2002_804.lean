import PlLaw.Ext

/-! DU/2002/804: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_804
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/489" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/449" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/886" => .uchylony
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1216" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/587" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/928" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/462" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/649" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/838" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1068" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/1400" => .uchylony
  | "DU/2001/1403" => .uchylony
  | "DU/2001/1407" => .obowiazujacy
  | "DU/2001/143" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | "DU/2001/1450" => .uchylony
  | "DU/2001/1452" => .obowiazujacy
  | "DU/2001/1509" => .obowiazujacy
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/166" => .obowiazujacy
  | "DU/2001/1789" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/247" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/472" => .uchylony
  | "DU/2001/475" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/498" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/641" => .uchylony
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/802" => .uchylony
  | "DU/2001/809" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/872" => .uchylony
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | "DU/2001/972" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/299" => .uchylony
  | "DU/2002/329" => .obowiazujacy
  | "DU/2002/363" => .uchylony
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/731" => .obowiazujacy
  | "DU/2002/831" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1999/931"⟩, ⟨11, "DU/2000/816"⟩, ⟨11, "DU/2000/1103"⟩, ⟨11, "DU/2001/143"⟩, ⟨11, "DU/2001/877"⟩, ⟨11, "DU/2001/1189"⟩, ⟨11, "DU/2002/365"⟩, ⟨11, "DU/2002/676"⟩, ⟨107, "DU/1992/78"⟩, ⟨107, "DU/1993/127"⟩, ⟨107, "DU/1995/426"⟩, ⟨107, "DU/1996/189"⟩, ⟨107, "DU/1996/680"⟩, ⟨107, "DU/1997/926"⟩, ⟨107, "DU/1997/943"⟩, ⟨107, "DU/1998/1126"⟩, ⟨107, "DU/2000/1193"⟩, ⟨107, "DU/2000/1268"⟩, ⟨107, "DU/2000/1315"⟩, ⟨107, "DU/2001/809"⟩, ⟨107, "DU/2001/1068"⟩, ⟨107, "DU/2001/1353"⟩, ⟨107, "DU/2001/1368"⟩, ⟨107, "DU/2002/365"⟩, ⟨107, "DU/2002/676"⟩, ⟨107, "DU/1966/151"⟩, ⟨110, "DU/2000/958"⟩, ⟨110, "DU/2001/1371"⟩, ⟨110, "DU/2002/253"⟩, ⟨110, "DU/2002/365"⟩, ⟨110, "DU/2002/676"⟩, ⟨110, "DU/1985/60"⟩, ⟨111, "DU/1990/462"⟩, ⟨111, "DU/1992/254"⟩, ⟨111, "DU/1993/52"⟩, ⟨111, "DU/1994/214"⟩, ⟨111, "DU/1995/515"⟩, ⟨111, "DU/1996/496"⟩, ⟨111, "DU/1996/583"⟩, ⟨111, "DU/1997/554"⟩, ⟨111, "DU/1997/770"⟩, ⟨111, "DU/1999/1255"⟩, ⟨111, "DU/2001/498"⟩, ⟨111, "DU/2001/1149"⟩, ⟨111, "DU/2001/1189"⟩, ⟨111, "DU/2002/676"⟩, ⟨112, "DU/2000/703"⟩, ⟨112, "DU/2000/816"⟩, ⟨112, "DU/2000/1104"⟩, ⟨112, "DU/2000/1228"⟩, ⟨112, "DU/2000/1324"⟩, ⟨112, "DU/2001/27"⟩, ⟨112, "DU/2001/64"⟩, ⟨112, "DU/2001/539"⟩, ⟨112, "DU/2001/961"⟩, ⟨112, "DU/2001/968"⟩, ⟨112, "DU/2001/1117"⟩, ⟨112, "DU/2001/1150"⟩, ⟨112, "DU/2001/1190"⟩, ⟨112, "DU/2001/1509"⟩, ⟨112, "DU/2002/253"⟩, ⟨112, "DU/2002/676"⟩, ⟨112, "DU/1991/350"⟩, ⟨113, "DU/1997/770"⟩, ⟨113, "DU/1997/943"⟩, ⟨113, "DU/2000/1268"⟩, ⟨113, "DU/2001/1189"⟩, ⟨116, "DU/2001/972"⟩, ⟨116, "DU/2001/1189"⟩, ⟨116, "DU/2001/1368"⟩, ⟨116, "DU/2002/365"⟩, ⟨129, "DU/1997/602"⟩, ⟨129, "DU/1997/779"⟩, ⟨129, "DU/1997/1086"⟩, ⟨129, "DU/1998/668"⟩, ⟨129, "DU/1998/872"⟩, ⟨129, "DU/1999/1216"⟩, ⟨129, "DU/2000/136"⟩, ⟨129, "DU/2000/483"⟩, ⟨129, "DU/2000/649"⟩, ⟨129, "DU/2001/1149"⟩, ⟨129, "DU/2001/1189"⟩, ⟨129, "DU/2001/1194"⟩, ⟨129, "DU/2001/1353"⟩, ⟨129, "DU/2001/1371"⟩, ⟨129, "DU/2001/1444"⟩, ⟨129, "DU/2001/1452"⟩, ⟨129, "DU/2002/253"⟩, ⟨129, "DU/2002/676"⟩, ⟨139, "DU/2002/365"⟩, ⟨139, "DU/2002/676"⟩, ⟨139, "DU/2002/731"⟩, ⟨140, "DU/1997/926"⟩, ⟨140, "DU/1997/1083"⟩, ⟨140, "DU/1998/668"⟩, ⟨140, "DU/1999/1062"⟩, ⟨140, "DU/2000/1037"⟩, ⟨140, "DU/2000/1268"⟩, ⟨140, "DU/2000/1315"⟩, ⟨140, "DU/2001/166"⟩, ⟨140, "DU/2001/459"⟩, ⟨140, "DU/2001/1189"⟩, ⟨140, "DU/2001/1368"⟩, ⟨140, "DU/2001/1452"⟩, ⟨145, "DU/2000/136"⟩, ⟨145, "DU/2000/718"⟩, ⟨145, "DU/2000/816"⟩, ⟨145, "DU/2000/1158"⟩, ⟨145, "DU/2000/1314"⟩, ⟨145, "DU/2001/18"⟩, ⟨145, "DU/2001/43"⟩, ⟨145, "DU/2001/761"⟩, ⟨145, "DU/2001/811"⟩, ⟨145, "DU/2001/1116"⟩, ⟨145, "DU/2001/1353"⟩, ⟨145, "DU/2001/1371"⟩, ⟨145, "DU/2001/1382"⟩, ⟨145, "DU/2001/1800"⟩, ⟨145, "DU/2002/253"⟩, ⟨145, "DU/2002/365"⟩, ⟨145, "DU/2002/676"⟩, ⟨145, "DU/1997/943"⟩, ⟨146, "DU/1999/587"⟩, ⟨146, "DU/2000/1250"⟩, ⟨146, "DU/2001/320"⟩, ⟨147, "DU/2001/1407"⟩, ⟨147, "DU/2002/329"⟩, ⟨147, "DU/2002/365"⟩, ⟨148, "DU/2000/136"⟩, ⟨148, "DU/2000/462"⟩, ⟨148, "DU/2001/1189"⟩, ⟨148, "DU/2001/1353"⟩, ⟨148, "DU/2001/1800"⟩, ⟨148, "DU/2002/676"⟩, ⟨151, "DU/1999/1255"⟩, ⟨151, "DU/2002/365"⟩, ⟨154, "DU/1999/930"⟩, ⟨154, "DU/2000/703"⟩, ⟨154, "DU/2000/717"⟩, ⟨154, "DU/2001/82"⟩, ⟨154, "DU/2001/1149"⟩, ⟨154, "DU/2002/365"⟩, ⟨154, "DU/2002/676"⟩, ⟨172, "DU/2002/253"⟩, ⟨172, "DU/2002/365"⟩, ⟨172, "DU/2002/676"⟩, ⟨173, "DU/2000/1250"⟩, ⟨173, "DU/2001/1789"⟩, ⟨173, "DU/2002/365"⟩, ⟨173, "DU/2002/676"⟩, ⟨176, "DU/2001/1189"⟩, ⟨176, "DU/2001/1800"⟩, ⟨176, "DU/2002/831"⟩, ⟨177, "DU/2001/1353"⟩, ⟨177, "DU/2001/1800"⟩, ⟨180, "DU/2001/1371"⟩, ⟨180, "DU/2002/253"⟩, ⟨185, "DU/1960/168"⟩, ⟨201, "DU/1974/141"⟩, ⟨206, "DU/1999/778"⟩, ⟨206, "DU/1999/1255"⟩, ⟨206, "DU/2001/1116"⟩, ⟨206, "DU/2001/1194"⟩, ⟨206, "DU/2001/1800"⟩, ⟨213, "DU/1999/360"⟩, ⟨213, "DU/1999/778"⟩, ⟨213, "DU/1999/1255"⟩, ⟨213, "DU/2000/69"⟩, ⟨213, "DU/2000/136"⟩, ⟨213, "DU/2000/1041"⟩, ⟨213, "DU/2000/1315"⟩, ⟨213, "DU/2001/497"⟩, ⟨213, "DU/2001/961"⟩, ⟨213, "DU/2001/1070"⟩, ⟨213, "DU/2001/1116"⟩, ⟨213, "DU/2001/1368"⟩, ⟨213, "DU/2001/1623"⟩, ⟨213, "DU/2002/676"⟩, ⟨220, "DU/1999/931"⟩, ⟨220, "DU/2000/1103"⟩, ⟨220, "DU/2001/877"⟩, ⟨220, "DU/2001/1189"⟩, ⟨220, "DU/2001/1353"⟩, ⟨220, "DU/2002/365"⟩, ⟨220, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/1999/572"⟩, ⟨11, "DU/2000/1216"⟩, ⟨11, "DU/1991/442"⟩, ⟨107, "DU/1991/161"⟩, ⟨110, "DU/2000/838"⟩, ⟨111, "DU/1991/422"⟩, ⟨111, "DU/1995/17"⟩, ⟨111, "DU/1995/163"⟩, ⟨111, "DU/1997/153"⟩, ⟨112, "DU/2000/176"⟩, ⟨112, "DU/2000/270"⟩, ⟨112, "DU/2001/764"⟩, ⟨112, "DU/2001/784"⟩, ⟨112, "DU/2001/1363"⟩, ⟨113, "DU/1996/489"⟩, ⟨116, "DU/2001/802"⟩, ⟨116, "DU/2001/1403"⟩, ⟨116, "DU/1997/117"⟩, ⟨129, "DU/2001/298"⟩, ⟨139, "DU/2001/1400"⟩, ⟨139, "DU/1997/739"⟩, ⟨140, "DU/1999/95"⟩, ⟨140, "DU/2000/1216"⟩, ⟨140, "DU/2001/475"⟩, ⟨145, "DU/1999/928"⟩, ⟨145, "DU/2000/489"⟩, ⟨145, "DU/2000/550"⟩, ⟨145, "DU/2000/852"⟩, ⟨145, "DU/2001/475"⟩, ⟨145, "DU/2001/634"⟩, ⟨145, "DU/2001/954"⟩, ⟨145, "DU/2001/1207"⟩, ⟨145, "DU/2001/1229"⟩, ⟨145, "DU/2001/1441"⟩, ⟨145, "DU/2001/1450"⟩, ⟨145, "DU/2002/655"⟩, ⟨146, "DU/1997/1026"⟩, ⟨146, "DU/1999/1178"⟩, ⟨146, "DU/2001/472"⟩, ⟨147, "DU/2001/872"⟩, ⟨147, "DU/1998/577"⟩, ⟨148, "DU/1999/95"⟩, ⟨148, "DU/2001/247"⟩, ⟨148, "DU/2001/298"⟩, ⟨148, "DU/2001/580"⟩, ⟨151, "DU/1999/802"⟩, ⟨172, "DU/2000/1216"⟩, ⟨172, "DU/2001/641"⟩, ⟨172, "DU/2002/299"⟩, ⟨206, "DU/1999/483"⟩, ⟨206, "DU/2001/1403"⟩, ⟨213, "DU/1998/1014"⟩, ⟨213, "DU/1999/485"⟩, ⟨213, "DU/2000/550"⟩, ⟨213, "DU/2000/1251"⟩, ⟨213, "DU/2001/499"⟩, ⟨213, "DU/2001/1082"⟩, ⟨213, "DU/2002/363"⟩, ⟨220, "DU/1997/449"⟩, ⟨220, "DU/1998/886"⟩, ⟨220, "DU/1999/483"⟩, ⟨220, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_804

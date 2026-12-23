import PlLaw.Ext

/-! DU/2002/365: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_365
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/318" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1994/670" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1996/640" => .uchylony
  | "DU/1996/680" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/1104" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/722" => .uchylony
  | "DU/1997/739" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1076" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/36" => .uchylony
  | "DU/1998/577" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/886" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/905" => .obowiazujacy
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1100" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/499" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/596" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/928" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1107" => .uchylony
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1316" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/805" => .uchylony
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/819" => .uchylony
  | "DU/2000/838" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1068" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1195" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1324" => .uchylony
  | "DU/2001/1352" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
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
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/166" => .obowiazujacy
  | "DU/2001/1789" => .obowiazujacy
  | "DU/2001/1792" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/424" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/580" => .uchylony
  | "DU/2001/628" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/641" => .uchylony
  | "DU/2001/748" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/802" => .uchylony
  | "DU/2001/809" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/858" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/92" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/972" => .obowiazujacy
  | "DU/2001/995" => .uchylony
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/299" => .uchylony
  | "DU/2002/329" => .obowiazujacy
  | "DU/2002/363" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/2000/1268"⟩, ⟨31, "DU/1992/78"⟩, ⟨31, "DU/1993/127"⟩, ⟨31, "DU/1995/426"⟩, ⟨31, "DU/1996/189"⟩, ⟨31, "DU/1996/680"⟩, ⟨31, "DU/1997/926"⟩, ⟨31, "DU/1997/943"⟩, ⟨31, "DU/1998/1126"⟩, ⟨31, "DU/2000/1193"⟩, ⟨31, "DU/2000/1268"⟩, ⟨31, "DU/2000/1315"⟩, ⟨31, "DU/2001/809"⟩, ⟨31, "DU/2001/1068"⟩, ⟨31, "DU/2001/1353"⟩, ⟨31, "DU/2001/1368"⟩, ⟨31, "DU/1966/151"⟩, ⟨34, "DU/2000/958"⟩, ⟨34, "DU/2001/1371"⟩, ⟨34, "DU/2002/253"⟩, ⟨34, "DU/1985/60"⟩, ⟨37, "DU/1997/272"⟩, ⟨37, "DU/1997/554"⟩, ⟨37, "DU/1997/769"⟩, ⟨37, "DU/1997/934"⟩, ⟨37, "DU/1999/1255"⟩, ⟨37, "DU/2000/483"⟩, ⟨37, "DU/2000/552"⟩, ⟨37, "DU/2000/1193"⟩, ⟨37, "DU/2001/961"⟩, ⟨37, "DU/2001/1084"⟩, ⟨37, "DU/2001/1189"⟩, ⟨37, "DU/2002/253"⟩, ⟨38, "DU/1999/931"⟩, ⟨38, "DU/2000/816"⟩, ⟨38, "DU/2000/1103"⟩, ⟨38, "DU/2001/143"⟩, ⟨38, "DU/2001/877"⟩, ⟨38, "DU/2001/1189"⟩, ⟨39, "DU/1993/127"⟩, ⟨39, "DU/1995/702"⟩, ⟨39, "DU/1997/776"⟩, ⟨39, "DU/1997/926"⟩, ⟨39, "DU/1997/943"⟩, ⟨39, "DU/1998/905"⟩, ⟨39, "DU/2001/459"⟩, ⟨39, "DU/2001/639"⟩, ⟨39, "DU/2001/1150"⟩, ⟨39, "DU/2002/185"⟩, ⟨40, "DU/2001/972"⟩, ⟨40, "DU/2001/1189"⟩, ⟨40, "DU/2001/1368"⟩, ⟨62, "DU/1999/931"⟩, ⟨62, "DU/2000/1103"⟩, ⟨62, "DU/2001/877"⟩, ⟨62, "DU/2001/1189"⟩, ⟨62, "DU/2001/1353"⟩, ⟨64, "DU/1997/939"⟩, ⟨64, "DU/1998/1118"⟩, ⟨64, "DU/1999/399"⟩, ⟨64, "DU/2000/1027"⟩, ⟨64, "DU/2000/1037"⟩, ⟨64, "DU/2000/1252"⟩, ⟨64, "DU/2000/1316"⟩, ⟨64, "DU/2001/64"⟩, ⟨64, "DU/2001/1084"⟩, ⟨64, "DU/2001/1195"⟩, ⟨64, "DU/2002/253"⟩, ⟨65, "DU/2000/136"⟩, ⟨65, "DU/2000/718"⟩, ⟨65, "DU/2000/816"⟩, ⟨65, "DU/2000/1158"⟩, ⟨65, "DU/2000/1314"⟩, ⟨65, "DU/2001/18"⟩, ⟨65, "DU/2001/43"⟩, ⟨65, "DU/2001/761"⟩, ⟨65, "DU/2001/811"⟩, ⟨65, "DU/2001/1116"⟩, ⟨65, "DU/2001/1353"⟩, ⟨65, "DU/2001/1371"⟩, ⟨65, "DU/2001/1382"⟩, ⟨65, "DU/2001/1800"⟩, ⟨65, "DU/2002/253"⟩, ⟨65, "DU/1997/943"⟩, ⟨68, "DU/2001/1407"⟩, ⟨68, "DU/2002/329"⟩, ⟨69, "DU/1998/887"⟩, ⟨69, "DU/1998/1118"⟩, ⟨69, "DU/1999/228"⟩, ⟨69, "DU/1999/636"⟩, ⟨69, "DU/1999/875"⟩, ⟨69, "DU/1999/1256"⟩, ⟨69, "DU/2000/118"⟩, ⟨69, "DU/2000/1041"⟩, ⟨69, "DU/2000/1104"⟩, ⟨69, "DU/2000/1249"⟩, ⟨69, "DU/2001/64"⟩, ⟨69, "DU/2001/459"⟩, ⟨69, "DU/2001/748"⟩, ⟨69, "DU/2001/1189"⟩, ⟨69, "DU/2001/1194"⟩, ⟨69, "DU/2001/1452"⟩, ⟨69, "DU/2001/1792"⟩, ⟨69, "DU/2002/253"⟩, ⟨70, "DU/1999/360"⟩, ⟨70, "DU/1999/778"⟩, ⟨70, "DU/1999/1255"⟩, ⟨70, "DU/2000/69"⟩, ⟨70, "DU/2000/136"⟩, ⟨70, "DU/2000/1041"⟩, ⟨70, "DU/2000/1315"⟩, ⟨70, "DU/2001/497"⟩, ⟨70, "DU/2001/961"⟩, ⟨70, "DU/2001/1070"⟩, ⟨70, "DU/2001/1116"⟩, ⟨70, "DU/2001/1368"⟩, ⟨70, "DU/2001/1623"⟩, ⟨73, "DU/1999/1255"⟩, ⟨115, "DU/1999/930"⟩, ⟨115, "DU/2000/703"⟩, ⟨115, "DU/2000/717"⟩, ⟨115, "DU/2001/82"⟩, ⟨115, "DU/2001/1149"⟩, ⟨118, "DU/2002/253"⟩, ⟨119, "DU/2000/1250"⟩, ⟨119, "DU/2001/1789"⟩, ⟨127, "DU/2001/811"⟩, ⟨127, "DU/2002/253"⟩, ⟨131, "DU/2001/1545"⟩, ⟨135, "DU/1997/926"⟩, ⟨135, "DU/1997/1083"⟩, ⟨135, "DU/1998/668"⟩, ⟨135, "DU/1999/1062"⟩, ⟨135, "DU/2000/1037"⟩, ⟨135, "DU/2000/1268"⟩, ⟨135, "DU/2000/1315"⟩, ⟨135, "DU/2001/166"⟩, ⟨135, "DU/2001/459"⟩, ⟨135, "DU/2001/1189"⟩, ⟨135, "DU/2001/1368"⟩, ⟨135, "DU/2001/1452"⟩, ⟨138, "DU/1960/168"⟩, ⟨153, "DU/1999/778"⟩, ⟨153, "DU/1999/1255"⟩, ⟨153, "DU/2001/1116"⟩, ⟨153, "DU/2001/1194"⟩, ⟨153, "DU/2001/1800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/1997/117"⟩, ⟨21, "DU/1997/117"⟩, ⟨28, "DU/1998/36"⟩, ⟨28, "DU/2000/1156"⟩, ⟨28, "DU/1961/318"⟩, ⟨31, "DU/1991/161"⟩, ⟨34, "DU/2000/838"⟩, ⟨37, "DU/1996/62"⟩, ⟨37, "DU/1997/685"⟩, ⟨37, "DU/1998/1015"⟩, ⟨37, "DU/1999/483"⟩, ⟨37, "DU/1999/1178"⟩, ⟨37, "DU/2000/819"⟩, ⟨37, "DU/2000/1216"⟩, ⟨37, "DU/2001/424"⟩, ⟨37, "DU/1990/344"⟩, ⟨38, "DU/1999/572"⟩, ⟨38, "DU/2000/1216"⟩, ⟨38, "DU/1991/442"⟩, ⟨39, "DU/1993/50"⟩, ⟨39, "DU/1993/599"⟩, ⟨39, "DU/1994/670"⟩, ⟨39, "DU/1995/231"⟩, ⟨39, "DU/1996/640"⟩, ⟨39, "DU/1997/722"⟩, ⟨39, "DU/1997/1104"⟩, ⟨39, "DU/1998/1076"⟩, ⟨39, "DU/1999/499"⟩, ⟨39, "DU/1999/596"⟩, ⟨39, "DU/1999/1100"⟩, ⟨39, "DU/2000/805"⟩, ⟨39, "DU/2000/1107"⟩, ⟨39, "DU/2001/92"⟩, ⟨39, "DU/2001/580"⟩, ⟨39, "DU/2001/858"⟩, ⟨39, "DU/2001/995"⟩, ⟨39, "DU/2001/1324"⟩, ⟨40, "DU/2001/802"⟩, ⟨40, "DU/2001/1403"⟩, ⟨40, "DU/1997/117"⟩, ⟨62, "DU/1997/449"⟩, ⟨62, "DU/1998/886"⟩, ⟨62, "DU/1999/483"⟩, ⟨62, "DU/1999/1178"⟩, ⟨63, "DU/2001/1400"⟩, ⟨63, "DU/1997/739"⟩, ⟨64, "DU/1998/1063"⟩, ⟨64, "DU/1999/95"⟩, ⟨64, "DU/2000/1191"⟩, ⟨64, "DU/2000/1216"⟩, ⟨64, "DU/2001/1450"⟩, ⟨65, "DU/1999/928"⟩, ⟨65, "DU/2000/489"⟩, ⟨65, "DU/2000/550"⟩, ⟨65, "DU/2000/852"⟩, ⟨65, "DU/2001/475"⟩, ⟨65, "DU/2001/634"⟩, ⟨65, "DU/2001/954"⟩, ⟨65, "DU/2001/1207"⟩, ⟨65, "DU/2001/1229"⟩, ⟨65, "DU/2001/1441"⟩, ⟨65, "DU/2001/1450"⟩, ⟨68, "DU/2001/872"⟩, ⟨68, "DU/1998/577"⟩, ⟨69, "DU/1999/802"⟩, ⟨69, "DU/2001/298"⟩, ⟨69, "DU/2001/1080"⟩, ⟨70, "DU/1998/1014"⟩, ⟨70, "DU/1999/485"⟩, ⟨70, "DU/2000/550"⟩, ⟨70, "DU/2000/1251"⟩, ⟨70, "DU/2001/499"⟩, ⟨70, "DU/2001/1082"⟩, ⟨70, "DU/2002/363"⟩, ⟨73, "DU/1999/802"⟩, ⟨118, "DU/2000/1216"⟩, ⟨118, "DU/2001/641"⟩, ⟨118, "DU/2002/299"⟩, ⟨126, "DU/2001/628"⟩, ⟨128, "DU/2001/1352"⟩, ⟨135, "DU/1999/95"⟩, ⟨135, "DU/2000/1216"⟩, ⟨135, "DU/2001/475"⟩, ⟨153, "DU/1999/483"⟩, ⟨153, "DU/2001/1403"⟩, ⟨158, "DU/1997/117"⟩, ⟨167, "DU/1997/117"⟩, ⟨178, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_365

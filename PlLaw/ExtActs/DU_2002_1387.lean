import PlLaw.Ext

/-! DU/2002/1387: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1387
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1994/670" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/489" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/1104" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/722" => .uchylony
  | "DU/1997/739" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1076" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/5" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/905" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1100" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/499" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/596" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1008" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1107" => .uchylony
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/383" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2000/805" => .uchylony
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1113" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1320" => .uchylony
  | "DU/2001/1324" => .uchylony
  | "DU/2001/1361" => .uchylony
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/143" => .obowiazujacy
  | "DU/2001/1452" => .obowiazujacy
  | "DU/2001/166" => .obowiazujacy
  | "DU/2001/1792" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/637" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/745" => .obowiazujacy
  | "DU/2001/748" => .obowiazujacy
  | "DU/2001/802" => .uchylony
  | "DU/2001/858" => .uchylony
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/92" => .uchylony
  | "DU/2001/972" => .obowiazujacy
  | "DU/2001/995" => .uchylony
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1177" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1272" => .uchylony
  | "DU/2002/1278" => .uchylony
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/794" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/924" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2002/974" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨0, "DU/1997/1083"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1999/1062"⟩, ⟨0, "DU/2000/1037"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2000/1315"⟩, ⟨0, "DU/2001/166"⟩, ⟨0, "DU/2001/459"⟩, ⟨0, "DU/2001/1189"⟩, ⟨0, "DU/2001/1368"⟩, ⟨0, "DU/2001/1452"⟩, ⟨0, "DU/2002/804"⟩, ⟨0, "DU/2002/1271"⟩, ⟨318, "DU/2001/509"⟩, ⟨318, "DU/1960/168"⟩, ⟨319, "DU/2002/1090"⟩, ⟨319, "DU/2002/1178"⟩, ⟨319, "DU/2002/1271"⟩, ⟨319, "DU/1966/151"⟩, ⟨322, "DU/2001/1368"⟩, ⟨322, "DU/1982/147"⟩, ⟨323, "DU/2002/1271"⟩, ⟨324, "DU/1999/931"⟩, ⟨324, "DU/2000/816"⟩, ⟨324, "DU/2000/1103"⟩, ⟨324, "DU/2001/143"⟩, ⟨324, "DU/2001/877"⟩, ⟨324, "DU/2001/1189"⟩, ⟨324, "DU/2002/365"⟩, ⟨324, "DU/2002/676"⟩, ⟨324, "DU/2002/804"⟩, ⟨324, "DU/2002/1178"⟩, ⟨324, "DU/2002/1271"⟩, ⟨342, "DU/1993/127"⟩, ⟨342, "DU/1995/702"⟩, ⟨342, "DU/1997/776"⟩, ⟨342, "DU/1997/926"⟩, ⟨342, "DU/1997/943"⟩, ⟨342, "DU/1998/905"⟩, ⟨342, "DU/2001/459"⟩, ⟨342, "DU/2001/639"⟩, ⟨342, "DU/2001/1150"⟩, ⟨342, "DU/2002/185"⟩, ⟨342, "DU/2002/365"⟩, ⟨342, "DU/2002/794"⟩, ⟨345, "DU/1995/515"⟩, ⟨345, "DU/1997/471"⟩, ⟨345, "DU/1997/679"⟩, ⟨345, "DU/1997/971"⟩, ⟨345, "DU/1998/1126"⟩, ⟨345, "DU/1999/853"⟩, ⟨345, "DU/2000/552"⟩, ⟨345, "DU/2001/508"⟩, ⟨345, "DU/2001/1070"⟩, ⟨345, "DU/2001/1113"⟩, ⟨351, "DU/2001/64"⟩, ⟨352, "DU/1997/770"⟩, ⟨352, "DU/1997/943"⟩, ⟨352, "DU/2000/1268"⟩, ⟨352, "DU/2001/1189"⟩, ⟨352, "DU/2002/804"⟩, ⟨353, "DU/1996/561"⟩, ⟨353, "DU/1996/775"⟩, ⟨353, "DU/1997/184"⟩, ⟨353, "DU/1997/603"⟩, ⟨353, "DU/1997/673"⟩, ⟨353, "DU/1997/770"⟩, ⟨353, "DU/1997/926"⟩, ⟨353, "DU/1998/668"⟩, ⟨353, "DU/1999/400"⟩, ⟨353, "DU/2000/180"⟩, ⟨353, "DU/2000/306"⟩, ⟨353, "DU/2000/383"⟩, ⟨353, "DU/2000/703"⟩, ⟨353, "DU/2000/948"⟩, ⟨353, "DU/2000/1315"⟩, ⟨353, "DU/2001/637"⟩, ⟨353, "DU/2001/745"⟩, ⟨353, "DU/2001/807"⟩, ⟨353, "DU/2002/253"⟩, ⟨354, "DU/2001/972"⟩, ⟨354, "DU/2001/1189"⟩, ⟨354, "DU/2001/1368"⟩, ⟨354, "DU/2002/365"⟩, ⟨354, "DU/2002/804"⟩, ⟨354, "DU/2002/1178"⟩, ⟨357, "DU/1997/776"⟩, ⟨357, "DU/1997/1082"⟩, ⟨357, "DU/1998/628"⟩, ⟨357, "DU/1998/668"⟩, ⟨357, "DU/1998/887"⟩, ⟨357, "DU/1998/1019"⟩, ⟨357, "DU/1998/1118"⟩, ⟨357, "DU/1999/486"⟩, ⟨357, "DU/1999/1001"⟩, ⟨357, "DU/1999/1101"⟩, ⟨357, "DU/1999/1280"⟩, ⟨357, "DU/2000/1249"⟩, ⟨357, "DU/2001/459"⟩, ⟨357, "DU/2001/1368"⟩, ⟨357, "DU/2001/1444"⟩, ⟨357, "DU/2001/1792"⟩, ⟨357, "DU/2001/1800"⟩, ⟨362, "DU/2002/1070"⟩, ⟨362, "DU/2002/1178"⟩, ⟨362, "DU/2002/1208"⟩, ⟨362, "DU/2002/1271"⟩, ⟨362, "DU/2002/1387"⟩, ⟨362, "DU/1997/939"⟩, ⟨366, "DU/1998/887"⟩, ⟨366, "DU/1998/1118"⟩, ⟨366, "DU/1999/228"⟩, ⟨366, "DU/1999/636"⟩, ⟨366, "DU/1999/875"⟩, ⟨366, "DU/1999/1256"⟩, ⟨366, "DU/2000/118"⟩, ⟨366, "DU/2000/1041"⟩, ⟨366, "DU/2000/1104"⟩, ⟨366, "DU/2000/1249"⟩, ⟨366, "DU/2001/64"⟩, ⟨366, "DU/2001/459"⟩, ⟨366, "DU/2001/748"⟩, ⟨366, "DU/2001/1189"⟩, ⟨366, "DU/2001/1194"⟩, ⟨366, "DU/2001/1452"⟩, ⟨366, "DU/2001/1792"⟩, ⟨366, "DU/2002/253"⟩, ⟨366, "DU/2002/365"⟩, ⟨366, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/95"⟩, ⟨0, "DU/2000/1216"⟩, ⟨0, "DU/2001/475"⟩, ⟨0, "DU/2002/984"⟩, ⟨318, "DU/2000/1071"⟩, ⟨318, "DU/2002/984"⟩, ⟨319, "DU/2002/968"⟩, ⟨319, "DU/2002/984"⟩, ⟨322, "DU/2001/1361"⟩, ⟨323, "DU/2002/924"⟩, ⟨323, "DU/1984/241"⟩, ⟨324, "DU/1999/572"⟩, ⟨324, "DU/2000/1216"⟩, ⟨324, "DU/1991/442"⟩, ⟨342, "DU/1993/50"⟩, ⟨342, "DU/1993/599"⟩, ⟨342, "DU/1994/670"⟩, ⟨342, "DU/1995/231"⟩, ⟨342, "DU/1996/640"⟩, ⟨342, "DU/1997/722"⟩, ⟨342, "DU/1997/1104"⟩, ⟨342, "DU/1998/1076"⟩, ⟨342, "DU/1999/499"⟩, ⟨342, "DU/1999/596"⟩, ⟨342, "DU/1999/1100"⟩, ⟨342, "DU/2000/805"⟩, ⟨342, "DU/2000/1107"⟩, ⟨342, "DU/2001/92"⟩, ⟨342, "DU/2001/580"⟩, ⟨342, "DU/2001/858"⟩, ⟨342, "DU/2001/995"⟩, ⟨342, "DU/2001/1324"⟩, ⟨342, "DU/2002/1272"⟩, ⟨345, "DU/1995/368"⟩, ⟨345, "DU/1997/739"⟩, ⟨345, "DU/1998/5"⟩, ⟨345, "DU/2000/704"⟩, ⟨345, "DU/2000/1008"⟩, ⟨345, "DU/2002/984"⟩, ⟨345, "DU/2002/1177"⟩, ⟨351, "DU/1996/2"⟩, ⟨351, "DU/1999/1178"⟩, ⟨351, "DU/2001/1081"⟩, ⟨352, "DU/1996/489"⟩, ⟨353, "DU/1997/945"⟩, ⟨353, "DU/1999/1178"⟩, ⟨353, "DU/2001/1320"⟩, ⟨353, "DU/2002/984"⟩, ⟨354, "DU/2001/802"⟩, ⟨354, "DU/2001/1403"⟩, ⟨354, "DU/2002/974"⟩, ⟨354, "DU/1997/117"⟩, ⟨357, "DU/2000/550"⟩, ⟨357, "DU/2001/1080"⟩, ⟨362, "DU/2002/665"⟩, ⟨366, "DU/1999/802"⟩, ⟨366, "DU/2001/298"⟩, ⟨366, "DU/2001/1080"⟩, ⟨366, "DU/2002/1278"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1387

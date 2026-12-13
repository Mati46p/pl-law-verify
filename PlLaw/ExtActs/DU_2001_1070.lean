import PlLaw.Ext

/-! DU/2001/1070: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1070
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1985/86" => .obowiazujacy
  | "DU/1986/202" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1989/436" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/48" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/950" => .uchylony
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1064" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1123" => .uchylony
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/180" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1008" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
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
  | "DU/2000/462" => .obowiazujacy
  | "DU/2000/5" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/551" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/553" => .obowiazujacy
  | "DU/2000/554" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/638" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/247" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/635" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/748" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨426, "DU/2000/136"⟩, ⟨426, "DU/2000/462"⟩, ⟨466, "DU/1998/887"⟩, ⟨466, "DU/1998/1118"⟩, ⟨466, "DU/1999/228"⟩, ⟨466, "DU/1999/636"⟩, ⟨466, "DU/1999/875"⟩, ⟨466, "DU/1999/1256"⟩, ⟨466, "DU/2000/118"⟩, ⟨466, "DU/2000/1041"⟩, ⟨466, "DU/2000/1104"⟩, ⟨466, "DU/2000/1249"⟩, ⟨466, "DU/2001/64"⟩, ⟨466, "DU/2001/459"⟩, ⟨466, "DU/2001/748"⟩, ⟨520, "DU/1974/141"⟩, ⟨748, "DU/1974/141"⟩, ⟨794, "DU/1998/1125"⟩, ⟨897, "DU/1999/360"⟩, ⟨897, "DU/1999/778"⟩, ⟨897, "DU/1999/1255"⟩, ⟨897, "DU/2000/69"⟩, ⟨897, "DU/2000/136"⟩, ⟨897, "DU/2000/1041"⟩, ⟨897, "DU/2000/1315"⟩, ⟨897, "DU/2001/497"⟩, ⟨897, "DU/2001/961"⟩, ⟨907, "DU/1964/296"⟩, ⟨907, "DU/1965/113"⟩, ⟨907, "DU/1975/234"⟩, ⟨907, "DU/1982/82"⟩, ⟨907, "DU/1982/210"⟩, ⟨907, "DU/1983/33"⟩, ⟨907, "DU/1985/86"⟩, ⟨907, "DU/1987/123"⟩, ⟨907, "DU/1990/198"⟩, ⟨907, "DU/1990/306"⟩, ⟨907, "DU/1990/318"⟩, ⟨907, "DU/1991/24"⟩, ⟨907, "DU/1991/92"⟩, ⟨907, "DU/1991/496"⟩, ⟨907, "DU/1993/53"⟩, ⟨907, "DU/1995/417"⟩, ⟨907, "DU/1996/110"⟩, ⟨907, "DU/1996/189"⟩, ⟨907, "DU/1996/350"⟩, ⟨907, "DU/1996/703"⟩, ⟨907, "DU/1997/270"⟩, ⟨907, "DU/1997/348"⟩, ⟨907, "DU/1997/471"⟩, ⟨907, "DU/1997/752"⟩, ⟨907, "DU/1997/769"⟩, ⟨907, "DU/1997/934"⟩, ⟨907, "DU/1997/940"⟩, ⟨907, "DU/1998/668"⟩, ⟨907, "DU/1998/757"⟩, ⟨907, "DU/1999/532"⟩, ⟨907, "DU/2000/269"⟩, ⟨907, "DU/2000/552"⟩, ⟨907, "DU/2000/665"⟩, ⟨907, "DU/2000/1037"⟩, ⟨907, "DU/2000/1314"⟩, ⟨907, "DU/2001/27"⟩, ⟨907, "DU/2001/508"⟩, ⟨907, "DU/2001/635"⟩, ⟨907, "DU/2001/1069"⟩, ⟨912, "DU/1982/124"⟩, ⟨912, "DU/1982/187"⟩, ⟨912, "DU/1983/33"⟩, ⟨912, "DU/1990/206"⟩, ⟨912, "DU/1996/367"⟩, ⟨912, "DU/1997/471"⟩, ⟨912, "DU/1997/943"⟩, ⟨912, "DU/1998/668"⟩, ⟨912, "DU/1999/853"⟩, ⟨912, "DU/2000/439"⟩, ⟨912, "DU/2000/1037"⟩, ⟨915, "DU/1982/145"⟩, ⟨915, "DU/1996/496"⟩, ⟨915, "DU/1997/471"⟩, ⟨915, "DU/1998/668"⟩, ⟨915, "DU/1999/853"⟩, ⟨915, "DU/1999/931"⟩, ⟨915, "DU/2000/545"⟩, ⟨915, "DU/2000/1037"⟩, ⟨918, "DU/1996/367"⟩, ⟨918, "DU/1997/471"⟩, ⟨918, "DU/1997/604"⟩, ⟨918, "DU/1997/679"⟩, ⟨918, "DU/1997/782"⟩, ⟨918, "DU/1999/853"⟩, ⟨918, "DU/1999/1255"⟩, ⟨918, "DU/2001/508"⟩, ⟨928, "DU/1985/85"⟩, ⟨928, "DU/1996/110"⟩, ⟨929, "DU/1996/367"⟩, ⟨929, "DU/1997/557"⟩, ⟨929, "DU/1997/604"⟩, ⟨929, "DU/1997/679"⟩, ⟨929, "DU/1997/752"⟩, ⟨929, "DU/1997/782"⟩, ⟨929, "DU/1998/607"⟩, ⟨929, "DU/1998/1016"⟩, ⟨929, "DU/1999/636"⟩, ⟨929, "DU/1999/853"⟩, ⟨929, "DU/1999/1255"⟩, ⟨929, "DU/2000/553"⟩, ⟨964, "DU/1998/204"⟩, ⟨964, "DU/1998/668"⟩, ⟨964, "DU/1998/1118"⟩, ⟨964, "DU/1999/360"⟩, ⟨964, "DU/1999/862"⟩, ⟨964, "DU/2000/136"⟩, ⟨964, "DU/1991/75"⟩, ⟨973, "DU/1991/91"⟩, ⟨973, "DU/2000/551"⟩, ⟨973, "DU/2000/1037"⟩, ⟨973, "DU/2000/1268"⟩, ⟨973, "DU/2001/635"⟩, ⟨974, "DU/1995/515"⟩, ⟨974, "DU/1997/471"⟩, ⟨974, "DU/1997/679"⟩, ⟨974, "DU/1997/971"⟩, ⟨974, "DU/1998/1126"⟩, ⟨974, "DU/1999/853"⟩, ⟨974, "DU/2000/552"⟩, ⟨974, "DU/2001/508"⟩, ⟨975, "DU/2000/552"⟩, ⟨975, "DU/2000/638"⟩, ⟨981, "DU/1997/753"⟩, ⟨981, "DU/1999/853"⟩, ⟨1036, "DU/1999/1255"⟩, ⟨1036, "DU/2000/554"⟩, ⟨1036, "DU/2001/1069"⟩, ⟨1037, "DU/1998/607"⟩, ⟨1038, "DU/1999/360"⟩, ⟨1038, "DU/1999/778"⟩, ⟨1038, "DU/1999/1255"⟩, ⟨1038, "DU/2000/69"⟩, ⟨1038, "DU/2000/136"⟩, ⟨1038, "DU/2000/1041"⟩, ⟨1038, "DU/2000/1315"⟩, ⟨1038, "DU/2001/497"⟩, ⟨1038, "DU/2001/961"⟩, ⟨1042, "DU/1999/1"⟩, ⟨1043, "DU/1998/1125"⟩, ⟨1119, "DU/1996/367"⟩, ⟨1119, "DU/1997/471"⟩, ⟨1119, "DU/1997/604"⟩, ⟨1119, "DU/1997/679"⟩, ⟨1119, "DU/1997/752"⟩, ⟨1119, "DU/1997/769"⟩, ⟨1119, "DU/1997/782"⟩, ⟨1119, "DU/1998/607"⟩, ⟨1119, "DU/1998/1118"⟩, ⟨1119, "DU/1999/180"⟩, ⟨1119, "DU/1999/636"⟩, ⟨1119, "DU/1999/853"⟩, ⟨1119, "DU/1999/931"⟩, ⟨1119, "DU/1999/1255"⟩, ⟨1119, "DU/2000/551"⟩, ⟨1119, "DU/2000/580"⟩, ⟨1119, "DU/2000/678"⟩, ⟨1119, "DU/2000/1193"⟩, ⟨1119, "DU/2000/1268"⟩, ⟨1119, "DU/2000/1314"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨426, "DU/1999/95"⟩, ⟨426, "DU/2001/247"⟩, ⟨426, "DU/2001/298"⟩, ⟨426, "DU/2001/580"⟩, ⟨466, "DU/1999/802"⟩, ⟨466, "DU/2001/298"⟩, ⟨897, "DU/1998/1014"⟩, ⟨897, "DU/1999/485"⟩, ⟨897, "DU/2000/550"⟩, ⟨897, "DU/2000/1251"⟩, ⟨897, "DU/2001/499"⟩, ⟨907, "DU/1974/157"⟩, ⟨907, "DU/1974/231"⟩, ⟨907, "DU/1984/241"⟩, ⟨907, "DU/1988/324"⟩, ⟨907, "DU/1989/21"⟩, ⟨907, "DU/1989/175"⟩, ⟨907, "DU/1990/88"⟩, ⟨907, "DU/1990/464"⟩, ⟨907, "DU/1994/509"⟩, ⟨907, "DU/1997/643"⟩, ⟨907, "DU/1997/882"⟩, ⟨907, "DU/1997/944"⟩, ⟨907, "DU/2000/852"⟩, ⟨907, "DU/2000/1191"⟩, ⟨907, "DU/2000/1319"⟩, ⟨912, "DU/1986/202"⟩, ⟨912, "DU/1995/17"⟩, ⟨912, "DU/1997/153"⟩, ⟨915, "DU/1989/175"⟩, ⟨918, "DU/1994/48"⟩, ⟨918, "DU/1995/163"⟩, ⟨918, "DU/1984/241"⟩, ⟨929, "DU/1994/70"⟩, ⟨929, "DU/1994/509"⟩, ⟨929, "DU/1995/163"⟩, ⟨929, "DU/1997/944"⟩, ⟨929, "DU/1998/1123"⟩, ⟨929, "DU/1985/138"⟩, ⟨964, "DU/1997/950"⟩, ⟨973, "DU/1997/153"⟩, ⟨973, "DU/1999/1178"⟩, ⟨973, "DU/2000/1216"⟩, ⟨974, "DU/1995/368"⟩, ⟨974, "DU/1997/739"⟩, ⟨974, "DU/2000/5"⟩, ⟨974, "DU/2000/704"⟩, ⟨974, "DU/2000/1008"⟩, ⟨975, "DU/1997/643"⟩, ⟨1036, "DU/1997/882"⟩, ⟨1038, "DU/1998/1014"⟩, ⟨1038, "DU/1999/485"⟩, ⟨1038, "DU/2000/550"⟩, ⟨1038, "DU/2000/1251"⟩, ⟨1038, "DU/2001/499"⟩, ⟨1055, "DU/1989/436"⟩, ⟨1119, "DU/1994/25"⟩, ⟨1119, "DU/1994/355"⟩, ⟨1119, "DU/1994/421"⟩, ⟨1119, "DU/1994/509"⟩, ⟨1119, "DU/1995/163"⟩, ⟨1119, "DU/1995/406"⟩, ⟨1119, "DU/1997/751"⟩, ⟨1119, "DU/1997/882"⟩, ⟨1119, "DU/1998/1064"⟩, ⟨1119, "DU/1985/137"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1070

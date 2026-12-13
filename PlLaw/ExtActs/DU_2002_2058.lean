import PlLaw.Ext

/-! DU/2002/2058: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_2058
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/723" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/874" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1310" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1447" => .obowiazujacy
  | "DU/2001/1508" => .obowiazujacy
  | "DU/2001/1509" => .obowiazujacy
  | "DU/2001/1546" => .obowiazujacy
  | "DU/2001/167" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/572" => .obowiazujacy
  | "DU/2001/601" => .obowiazujacy
  | "DU/2001/635" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/724" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1102" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1146" => .obowiazujacy
  | "DU/2002/1182" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1384" => .obowiazujacy
  | "DU/2002/1515" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/199" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/265" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/715" => .obowiazujacy
  | "DU/2002/764" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/27"⟩, ⟨0, "DU/2001/601"⟩, ⟨0, "DU/2001/1802"⟩, ⟨76, "DU/1964/296"⟩, ⟨76, "DU/1965/113"⟩, ⟨76, "DU/1975/234"⟩, ⟨76, "DU/1982/82"⟩, ⟨76, "DU/1982/210"⟩, ⟨76, "DU/1983/33"⟩, ⟨76, "DU/1985/86"⟩, ⟨76, "DU/1987/123"⟩, ⟨76, "DU/1990/198"⟩, ⟨76, "DU/1990/306"⟩, ⟨76, "DU/1990/318"⟩, ⟨76, "DU/1991/24"⟩, ⟨76, "DU/1991/92"⟩, ⟨76, "DU/1991/496"⟩, ⟨76, "DU/1993/53"⟩, ⟨76, "DU/1995/417"⟩, ⟨76, "DU/1996/110"⟩, ⟨76, "DU/1996/189"⟩, ⟨76, "DU/1996/350"⟩, ⟨76, "DU/1996/703"⟩, ⟨76, "DU/1997/270"⟩, ⟨76, "DU/1997/348"⟩, ⟨76, "DU/1997/471"⟩, ⟨76, "DU/1997/752"⟩, ⟨76, "DU/1997/769"⟩, ⟨76, "DU/1997/934"⟩, ⟨76, "DU/1997/940"⟩, ⟨76, "DU/1998/668"⟩, ⟨76, "DU/1998/757"⟩, ⟨76, "DU/1999/532"⟩, ⟨76, "DU/2000/269"⟩, ⟨76, "DU/2000/552"⟩, ⟨76, "DU/2000/665"⟩, ⟨76, "DU/2000/1037"⟩, ⟨76, "DU/2000/1314"⟩, ⟨76, "DU/2001/27"⟩, ⟨76, "DU/2001/508"⟩, ⟨76, "DU/2001/635"⟩, ⟨76, "DU/2001/1069"⟩, ⟨76, "DU/2001/1070"⟩, ⟨76, "DU/2001/1353"⟩, ⟨76, "DU/2001/1368"⟩, ⟨76, "DU/2001/1546"⟩, ⟨76, "DU/2002/253"⟩, ⟨76, "DU/2002/265"⟩, ⟨76, "DU/2002/676"⟩, ⟨76, "DU/2002/764"⟩, ⟨76, "DU/2002/1069"⟩, ⟨76, "DU/2002/1102"⟩, ⟨76, "DU/2002/1271"⟩, ⟨79, "DU/1995/654"⟩, ⟨79, "DU/1996/32"⟩, ⟨79, "DU/1996/110"⟩, ⟨79, "DU/1996/189"⟩, ⟨79, "DU/1997/183"⟩, ⟨79, "DU/1997/723"⟩, ⟨79, "DU/1997/769"⟩, ⟨79, "DU/1999/399"⟩, ⟨79, "DU/1999/636"⟩, ⟨79, "DU/1999/874"⟩, ⟨79, "DU/1999/1151"⟩, ⟨79, "DU/2001/27"⟩, ⟨79, "DU/2001/572"⟩, ⟨79, "DU/2001/724"⟩, ⟨79, "DU/1982/210"⟩, ⟨83, "DU/2000/703"⟩, ⟨83, "DU/2000/816"⟩, ⟨83, "DU/2000/1104"⟩, ⟨83, "DU/2000/1228"⟩, ⟨83, "DU/2000/1324"⟩, ⟨83, "DU/2001/27"⟩, ⟨83, "DU/2001/64"⟩, ⟨83, "DU/2001/539"⟩, ⟨83, "DU/2001/961"⟩, ⟨83, "DU/2001/968"⟩, ⟨83, "DU/2001/1117"⟩, ⟨83, "DU/2001/1150"⟩, ⟨83, "DU/2001/1190"⟩, ⟨83, "DU/2001/1509"⟩, ⟨83, "DU/2002/199"⟩, ⟨83, "DU/2002/253"⟩, ⟨83, "DU/2002/676"⟩, ⟨83, "DU/2002/715"⟩, ⟨83, "DU/2002/804"⟩, ⟨83, "DU/2002/1146"⟩, ⟨83, "DU/2002/1182"⟩, ⟨83, "DU/2002/1384"⟩, ⟨83, "DU/2002/1515"⟩, ⟨83, "DU/2002/1679"⟩, ⟨83, "DU/1991/350"⟩, ⟨84, "DU/2001/27"⟩, ⟨84, "DU/2001/167"⟩, ⟨84, "DU/2001/1800"⟩, ⟨84, "DU/2002/253"⟩, ⟨84, "DU/2002/1271"⟩, ⟨84, "DU/2002/1824"⟩, ⟨84, "DU/1995/654"⟩, ⟨88, "DU/1996/32"⟩, ⟨88, "DU/1996/496"⟩, ⟨88, "DU/1997/508"⟩, ⟨88, "DU/1997/652"⟩, ⟨88, "DU/2000/27"⟩, ⟨88, "DU/2000/1310"⟩, ⟨88, "DU/2001/27"⟩, ⟨88, "DU/2001/1508"⟩, ⟨88, "DU/2002/253"⟩, ⟨88, "DU/2002/1090"⟩, ⟨93, "DU/2001/1447"⟩, ⟨93, "DU/2001/1800"⟩, ⟨93, "DU/2002/253"⟩, ⟨93, "DU/2002/676"⟩, ⟨93, "DU/2002/1070"⟩, ⟨93, "DU/2002/1112"⟩, ⟨93, "DU/2002/1271"⟩, ⟨93, "DU/2002/1682"⟩, ⟨93, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨76, "DU/1974/157"⟩, ⟨76, "DU/1974/231"⟩, ⟨76, "DU/1984/241"⟩, ⟨76, "DU/1988/324"⟩, ⟨76, "DU/1989/21"⟩, ⟨76, "DU/1989/175"⟩, ⟨76, "DU/1990/88"⟩, ⟨76, "DU/1990/464"⟩, ⟨76, "DU/1994/509"⟩, ⟨76, "DU/1997/643"⟩, ⟨76, "DU/1997/882"⟩, ⟨76, "DU/1997/944"⟩, ⟨76, "DU/2000/852"⟩, ⟨76, "DU/2000/1191"⟩, ⟨76, "DU/2000/1319"⟩, ⟨79, "DU/1995/288"⟩, ⟨83, "DU/2000/176"⟩, ⟨83, "DU/2000/270"⟩, ⟨83, "DU/2001/764"⟩, ⟨83, "DU/2001/784"⟩, ⟨83, "DU/2001/1363"⟩, ⟨84, "DU/2000/1070"⟩, ⟨93, "DU/2000/543"⟩, ⟨93, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_2058

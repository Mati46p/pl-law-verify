import PlLaw.Ext

/-! DU/2001/627: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_627
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1953/93" => .obowiazujacy
  | "DU/1959/167" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/48" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/150" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1970/138" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1982/80" => .obowiazujacy
  | "DU/1983/200" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1985/91" => .obowiazujacy
  | "DU/1987/180" => .obowiazujacy
  | "DU/1989/139" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/349" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/183" => .uchylony
  | "DU/1993/248" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/368" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/145" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1079" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/299" => .uchylony
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/511" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/773" => .uchylony
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1150" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1279" => .uchylony
  | "DU/1999/139" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/437" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/750" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1008" => .uchylony
  | "DU/2000/1009" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1086" => .uchylony
  | "DU/2000/1126" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1167" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/272" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/462" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/5" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/679" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/693" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2000/991" => .uchylony
  | "DU/2001/124" => .uchylony
  | "DU/2001/166" => .obowiazujacy
  | "DU/2001/167" => .obowiazujacy
  | "DU/2001/21" => .uchylony
  | "DU/2001/247" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/628" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2000/136"⟩, ⟨16, "DU/2000/462"⟩, ⟨53, "DU/2000/958"⟩, ⟨53, "DU/2000/1193"⟩, ⟨53, "DU/2001/509"⟩, ⟨81, "DU/2000/1268"⟩, ⟨81, "DU/1989/163"⟩, ⟨97, "DU/1989/192"⟩, ⟨97, "DU/1990/198"⟩, ⟨97, "DU/1991/131"⟩, ⟨97, "DU/1991/335"⟩, ⟨97, "DU/1995/243"⟩, ⟨97, "DU/1996/496"⟩, ⟨97, "DU/1997/554"⟩, ⟨97, "DU/1998/668"⟩, ⟨97, "DU/2000/136"⟩, ⟨97, "DU/2000/1268"⟩, ⟨97, "DU/2001/43"⟩, ⟨162, "DU/1992/254"⟩, ⟨162, "DU/1995/713"⟩, ⟨162, "DU/1996/409"⟩, ⟨162, "DU/1997/72"⟩, ⟨162, "DU/1997/272"⟩, ⟨162, "DU/1997/349"⟩, ⟨162, "DU/1998/668"⟩, ⟨170, "DU/1996/622"⟩, ⟨170, "DU/1997/770"⟩, ⟨172, "DU/1991/335"⟩, ⟨172, "DU/1996/496"⟩, ⟨172, "DU/1997/770"⟩, ⟨172, "DU/1997/943"⟩, ⟨172, "DU/1998/668"⟩, ⟨172, "DU/2000/136"⟩, ⟨188, "DU/1995/439"⟩, ⟨188, "DU/1996/775"⟩, ⟨188, "DU/1997/554"⟩, ⟨188, "DU/1997/769"⟩, ⟨188, "DU/1998/632"⟩, ⟨188, "DU/1998/668"⟩, ⟨207, "DU/1960/168"⟩, ⟨279, "DU/1960/168"⟩, ⟨285, "DU/1960/168"⟩, ⟨327, "DU/1999/412"⟩, ⟨327, "DU/2000/136"⟩, ⟨327, "DU/2000/1268"⟩, ⟨327, "DU/2001/42"⟩, ⟨337, "DU/2000/1268"⟩, ⟨337, "DU/2001/42"⟩, ⟨337, "DU/1994/414"⟩, ⟨338, "DU/1996/496"⟩, ⟨338, "DU/1997/554"⟩, ⟨338, "DU/1997/726"⟩, ⟨338, "DU/1998/668"⟩, ⟨338, "DU/2000/1268"⟩, ⟨344, "DU/1994/627"⟩, ⟨344, "DU/1998/668"⟩, ⟨344, "DU/2000/136"⟩, ⟨344, "DU/1982/80"⟩, ⟨345, "DU/2000/958"⟩, ⟨345, "DU/2000/1268"⟩, ⟨345, "DU/1991/444"⟩, ⟨346, "DU/1994/627"⟩, ⟨346, "DU/1996/496"⟩, ⟨346, "DU/1996/775"⟩, ⟨346, "DU/1998/668"⟩, ⟨346, "DU/2000/958"⟩, ⟨354, "DU/1960/168"⟩, ⟨556, "DU/1995/713"⟩, ⟨556, "DU/1997/72"⟩, ⟨556, "DU/1997/554"⟩, ⟨556, "DU/1997/715"⟩, ⟨556, "DU/1997/884"⟩, ⟨556, "DU/1998/668"⟩, ⟨556, "DU/1999/401"⟩, ⟨556, "DU/2000/1268"⟩, ⟨556, "DU/1999/778"⟩, ⟨556, "DU/1985/91"⟩, ⟨557, "DU/1997/724"⟩, ⟨557, "DU/1998/668"⟩, ⟨557, "DU/1998/715"⟩, ⟨557, "DU/2000/136"⟩, ⟨558, "DU/1995/78"⟩, ⟨558, "DU/1997/370"⟩, ⟨558, "DU/1997/505"⟩, ⟨558, "DU/1997/1079"⟩, ⟨558, "DU/1998/668"⟩, ⟨558, "DU/2000/136"⟩, ⟨558, "DU/2000/1268"⟩, ⟨744, "DU/1997/926"⟩, ⟨744, "DU/1997/1083"⟩, ⟨744, "DU/1998/668"⟩, ⟨744, "DU/1999/1062"⟩, ⟨744, "DU/2000/1037"⟩, ⟨744, "DU/2000/1268"⟩, ⟨744, "DU/2000/1315"⟩, ⟨744, "DU/2001/166"⟩, ⟨744, "DU/2001/459"⟩, ⟨939, "DU/1997/741"⟩, ⟨1322, "DU/1960/168"⟩, ⟨1464, "DU/1999/360"⟩, ⟨1464, "DU/1999/778"⟩, ⟨1464, "DU/1999/1255"⟩, ⟨1464, "DU/2000/69"⟩, ⟨1464, "DU/2000/136"⟩, ⟨1464, "DU/2000/1041"⟩, ⟨1464, "DU/2000/1315"⟩, ⟨1464, "DU/2001/497"⟩, ⟨1485, "DU/2000/136"⟩, ⟨1485, "DU/2000/1027"⟩, ⟨1533, "DU/1987/180"⟩, ⟨1533, "DU/1989/192"⟩, ⟨1533, "DU/1990/198"⟩, ⟨1533, "DU/1998/1116"⟩, ⟨1533, "DU/2000/1268"⟩, ⟨1624, "DU/2000/1268"⟩, ⟨1651, "DU/1953/93"⟩, ⟨1651, "DU/1970/138"⟩, ⟨1651, "DU/1996/496"⟩, ⟨1651, "DU/1998/668"⟩, ⟨1662, "DU/1992/78"⟩, ⟨1662, "DU/1993/127"⟩, ⟨1662, "DU/1995/426"⟩, ⟨1662, "DU/1996/189"⟩, ⟨1662, "DU/1996/680"⟩, ⟨1662, "DU/1997/926"⟩, ⟨1662, "DU/1997/943"⟩, ⟨1662, "DU/1998/1126"⟩, ⟨1662, "DU/2000/1193"⟩, ⟨1662, "DU/2000/1268"⟩, ⟨1662, "DU/2000/1315"⟩, ⟨1662, "DU/1966/151"⟩, ⟨1795, "DU/1991/351"⟩, ⟨1795, "DU/1994/414"⟩, ⟨1795, "DU/1996/496"⟩, ⟨1795, "DU/1997/725"⟩, ⟨1795, "DU/1997/770"⟩, ⟨1795, "DU/1998/668"⟩, ⟨1795, "DU/1998/1126"⟩, ⟨1795, "DU/2000/1268"⟩, ⟨2024, "DU/1997/272"⟩, ⟨2024, "DU/1997/770"⟩, ⟨2024, "DU/2000/1268"⟩, ⟨2116, "DU/1964/93"⟩, ⟨2120, "DU/1964/93"⟩, ⟨2296, "DU/1960/168"⟩, ⟨2439, "DU/1997/484"⟩, ⟨2439, "DU/1997/511"⟩, ⟨2439, "DU/2000/693"⟩, ⟨2439, "DU/2000/958"⟩, ⟨2439, "DU/2001/167"⟩, ⟨2465, "DU/1998/576"⟩, ⟨2465, "DU/1998/1060"⟩, ⟨2465, "DU/1998/1126"⟩, ⟨2465, "DU/2000/136"⟩, ⟨2465, "DU/2000/306"⟩, ⟨2465, "DU/2000/718"⟩, ⟨2465, "DU/2000/985"⟩, ⟨2465, "DU/2000/1009"⟩, ⟨2465, "DU/2000/1041"⟩, ⟨2465, "DU/2001/497"⟩, ⟨2535, "DU/1995/515"⟩, ⟨2535, "DU/1997/471"⟩, ⟨2535, "DU/1997/679"⟩, ⟨2535, "DU/1997/971"⟩, ⟨2535, "DU/1998/1126"⟩, ⟨2535, "DU/1999/853"⟩, ⟨2535, "DU/2000/552"⟩, ⟨2535, "DU/2001/508"⟩, ⟨2535, "DU/1960/168"⟩, ⟨2618, "DU/1960/168"⟩, ⟨2654, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/1999/95"⟩, ⟨16, "DU/2001/247"⟩, ⟨16, "DU/2001/298"⟩, ⟨16, "DU/2001/580"⟩, ⟨39, "DU/2001/628"⟩, ⟨53, "DU/1999/1178"⟩, ⟨81, "DU/2000/1086"⟩, ⟨97, "DU/1974/230"⟩, ⟨97, "DU/1980/6"⟩, ⟨97, "DU/1983/201"⟩, ⟨97, "DU/1989/139"⟩, ⟨97, "DU/1990/222"⟩, ⟨97, "DU/1993/183"⟩, ⟨97, "DU/1994/96"⟩, ⟨97, "DU/1997/299"⟩, ⟨97, "DU/1997/885"⟩, ⟨97, "DU/2000/991"⟩, ⟨97, "DU/2000/1157"⟩, ⟨162, "DU/1991/492"⟩, ⟨162, "DU/1994/415"⟩, ⟨162, "DU/1997/885"⟩, ⟨162, "DU/2001/21"⟩, ⟨170, "DU/1997/369"⟩, ⟨170, "DU/2000/272"⟩, ⟨172, "DU/1997/885"⟩, ⟨172, "DU/2000/1157"⟩, ⟨172, "DU/2001/452"⟩, ⟨327, "DU/1999/139"⟩, ⟨327, "DU/1999/1279"⟩, ⟨327, "DU/2000/1157"⟩, ⟨327, "DU/2001/124"⟩, ⟨327, "DU/1994/415"⟩, ⟨337, "DU/2000/1126"⟩, ⟨337, "DU/2000/1157"⟩, ⟨338, "DU/1994/96"⟩, ⟨338, "DU/1997/885"⟩, ⟨338, "DU/2000/1157"⟩, ⟨344, "DU/1989/349"⟩, ⟨345, "DU/2000/679"⟩, ⟨346, "DU/1997/885"⟩, ⟨346, "DU/2000/550"⟩, ⟨346, "DU/2000/1157"⟩, ⟨556, "DU/1997/369"⟩, ⟨556, "DU/1999/750"⟩, ⟨556, "DU/1996/145"⟩, ⟨557, "DU/2001/21"⟩, ⟨744, "DU/1999/95"⟩, ⟨744, "DU/2000/1216"⟩, ⟨744, "DU/2001/475"⟩, ⟨939, "DU/2000/543"⟩, ⟨1464, "DU/1998/1014"⟩, ⟨1464, "DU/1999/485"⟩, ⟨1464, "DU/2000/550"⟩, ⟨1464, "DU/2000/1251"⟩, ⟨1464, "DU/2001/499"⟩, ⟨1485, "DU/1998/773"⟩, ⟨1485, "DU/1999/437"⟩, ⟨1485, "DU/2000/1167"⟩, ⟨1485, "DU/2001/580"⟩, ⟨1485, "DU/1994/344"⟩, ⟨1533, "DU/1966/150"⟩, ⟨1624, "DU/1999/1150"⟩, ⟨1624, "DU/1962/48"⟩, ⟨1651, "DU/1959/167"⟩, ⟨1651, "DU/1983/200"⟩, ⟨1662, "DU/1991/161"⟩, ⟨1795, "DU/1994/96"⟩, ⟨2024, "DU/1993/248"⟩, ⟨2024, "DU/2000/489"⟩, ⟨2439, "DU/2000/550"⟩, ⟨2465, "DU/1998/1014"⟩, ⟨2465, "DU/2000/550"⟩, ⟨2535, "DU/1995/368"⟩, ⟨2535, "DU/1997/739"⟩, ⟨2535, "DU/2000/5"⟩, ⟨2535, "DU/2000/704"⟩, ⟨2535, "DU/2000/1008"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_627

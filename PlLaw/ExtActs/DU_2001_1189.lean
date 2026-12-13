import PlLaw.Ext

/-! DU/2001/1189: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1189
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1985/91" => .obowiazujacy
  | "DU/1986/180" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/165" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/44" => .uchylony
  | "DU/1996/489" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/449" => .uchylony
  | "DU/1997/495" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/945" => .uchylony
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1123" => .uchylony
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/610" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/886" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1216" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/500" => .uchylony
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/572" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/750" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1086" => .uchylony
  | "DU/2000/1092" => .uchylony
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/462" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/5" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/553" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/648" => .obowiazujacy
  | "DU/2000/649" => .obowiazujacy
  | "DU/2000/679" => .uchylony
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/819" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1079" => .uchylony
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1087" => .uchylony
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/143" => .obowiazujacy
  | "DU/2001/166" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2001/247" => .uchylony
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/424" => .uchylony
  | "DU/2001/452" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/465" => .obowiazujacy
  | "DU/2001/474" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/476" => .obowiazujacy
  | "DU/2001/498" => .obowiazujacy
  | "DU/2001/506" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/635" => .obowiazujacy
  | "DU/2001/638" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/748" => .obowiazujacy
  | "DU/2001/802" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/875" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/925" => .uchylony
  | "DU/2001/960" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/972" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/2000/136"⟩, ⟨25, "DU/2000/580"⟩, ⟨25, "DU/2001/474"⟩, ⟨25, "DU/2001/509"⟩, ⟨25, "DU/2000/462"⟩, ⟨191, "DU/1992/174"⟩, ⟨191, "DU/1992/254"⟩, ⟨191, "DU/1996/56"⟩, ⟨191, "DU/1996/496"⟩, ⟨191, "DU/1997/31"⟩, ⟨191, "DU/1997/554"⟩, ⟨191, "DU/1997/770"⟩, ⟨191, "DU/1998/961"⟩, ⟨191, "DU/2000/136"⟩, ⟨191, "DU/2001/506"⟩, ⟨191, "DU/2001/877"⟩, ⟨191, "DU/2001/961"⟩, ⟨195, "DU/1982/147"⟩, ⟨195, "DU/1991/92"⟩, ⟨195, "DU/1991/496"⟩, ⟨195, "DU/1994/388"⟩, ⟨195, "DU/1996/499"⟩, ⟨195, "DU/1997/752"⟩, ⟨195, "DU/1997/926"⟩, ⟨195, "DU/1997/940"⟩, ⟨195, "DU/1998/668"⟩, ⟨195, "DU/2001/459"⟩, ⟨195, "DU/2001/635"⟩, ⟨196, "DU/2000/1268"⟩, ⟨196, "DU/2001/875"⟩, ⟨196, "DU/1985/91"⟩, ⟨197, "DU/1996/367"⟩, ⟨197, "DU/1997/557"⟩, ⟨197, "DU/1997/604"⟩, ⟨197, "DU/1997/679"⟩, ⟨197, "DU/1997/752"⟩, ⟨197, "DU/1997/782"⟩, ⟨197, "DU/1998/607"⟩, ⟨197, "DU/1998/1016"⟩, ⟨197, "DU/1999/636"⟩, ⟨197, "DU/1999/853"⟩, ⟨197, "DU/1999/1255"⟩, ⟨197, "DU/2000/553"⟩, ⟨197, "DU/2001/1070"⟩, ⟨198, "DU/1988/132"⟩, ⟨198, "DU/1989/154"⟩, ⟨198, "DU/1990/198"⟩, ⟨198, "DU/1995/417"⟩, ⟨198, "DU/1998/757"⟩, ⟨198, "DU/1999/532"⟩, ⟨198, "DU/2001/476"⟩, ⟨199, "DU/2000/1268"⟩, ⟨199, "DU/1989/163"⟩, ⟨200, "DU/2001/465"⟩, ⟨200, "DU/2001/877"⟩, ⟨200, "DU/2001/1084"⟩, ⟨200, "DU/2001/1149"⟩, ⟨200, "DU/1990/179"⟩, ⟨204, "DU/1997/272"⟩, ⟨204, "DU/1997/554"⟩, ⟨204, "DU/1997/769"⟩, ⟨204, "DU/1997/934"⟩, ⟨204, "DU/1999/1255"⟩, ⟨204, "DU/2000/483"⟩, ⟨204, "DU/2000/552"⟩, ⟨204, "DU/2000/1193"⟩, ⟨204, "DU/2001/961"⟩, ⟨204, "DU/2001/1084"⟩, ⟨205, "DU/1990/462"⟩, ⟨205, "DU/1992/254"⟩, ⟨205, "DU/1993/52"⟩, ⟨205, "DU/1994/214"⟩, ⟨205, "DU/1995/515"⟩, ⟨205, "DU/1996/496"⟩, ⟨205, "DU/1996/583"⟩, ⟨205, "DU/1997/554"⟩, ⟨205, "DU/1997/770"⟩, ⟨205, "DU/1999/1255"⟩, ⟨205, "DU/2001/498"⟩, ⟨205, "DU/2001/1149"⟩, ⟨209, "DU/1991/335"⟩, ⟨209, "DU/1996/496"⟩, ⟨209, "DU/1997/770"⟩, ⟨209, "DU/1997/943"⟩, ⟨209, "DU/1998/668"⟩, ⟨209, "DU/2000/136"⟩, ⟨209, "DU/2001/811"⟩, ⟨209, "DU/2001/1085"⟩, ⟨210, "DU/1991/400"⟩, ⟨210, "DU/1992/86"⟩, ⟨210, "DU/1992/254"⟩, ⟨210, "DU/1994/214"⟩, ⟨210, "DU/1996/496"⟩, ⟨210, "DU/1996/723"⟩, ⟨210, "DU/1997/554"⟩, ⟨210, "DU/1998/668"⟩, ⟨210, "DU/1999/436"⟩, ⟨210, "DU/1999/1255"⟩, ⟨210, "DU/2001/874"⟩, ⟨211, "DU/1999/931"⟩, ⟨211, "DU/2000/816"⟩, ⟨211, "DU/2000/1103"⟩, ⟨211, "DU/2001/143"⟩, ⟨211, "DU/2001/877"⟩, ⟨214, "DU/2000/958"⟩, ⟨214, "DU/2000/1268"⟩, ⟨214, "DU/1991/444"⟩, ⟨215, "DU/2001/1085"⟩, ⟨216, "DU/1995/702"⟩, ⟨217, "DU/1995/713"⟩, ⟨217, "DU/1997/72"⟩, ⟨217, "DU/1997/554"⟩, ⟨217, "DU/1997/715"⟩, ⟨217, "DU/1997/884"⟩, ⟨217, "DU/1998/668"⟩, ⟨217, "DU/1999/401"⟩, ⟨217, "DU/2000/1268"⟩, ⟨217, "DU/2001/875"⟩, ⟨218, "DU/1996/496"⟩, ⟨218, "DU/1997/554"⟩, ⟨218, "DU/1999/1255"⟩, ⟨218, "DU/2001/877"⟩, ⟨218, "DU/2001/1149"⟩, ⟨219, "DU/1997/770"⟩, ⟨219, "DU/1997/943"⟩, ⟨219, "DU/2000/1268"⟩, ⟨220, "DU/2001/972"⟩, ⟨221, "DU/1999/931"⟩, ⟨221, "DU/2000/1103"⟩, ⟨221, "DU/2001/877"⟩, ⟨224, "DU/1997/602"⟩, ⟨224, "DU/1997/779"⟩, ⟨224, "DU/1997/1086"⟩, ⟨224, "DU/1998/668"⟩, ⟨224, "DU/1998/872"⟩, ⟨224, "DU/1999/1216"⟩, ⟨224, "DU/2000/136"⟩, ⟨224, "DU/2000/483"⟩, ⟨224, "DU/2000/649"⟩, ⟨224, "DU/2001/1149"⟩, ⟨227, "DU/1997/769"⟩, ⟨228, "DU/1998/669"⟩, ⟨228, "DU/1998/715"⟩, ⟨228, "DU/2000/702"⟩, ⟨228, "DU/2000/1037"⟩, ⟨228, "DU/2000/1099"⟩, ⟨228, "DU/2000/1315"⟩, ⟨231, "DU/1997/934"⟩, ⟨231, "DU/1998/610"⟩, ⟨231, "DU/1998/668"⟩, ⟨231, "DU/1998/1118"⟩, ⟨231, "DU/1999/1256"⟩, ⟨231, "DU/2000/702"⟩, ⟨231, "DU/2001/64"⟩, ⟨232, "DU/1997/926"⟩, ⟨232, "DU/1997/1083"⟩, ⟨232, "DU/1998/668"⟩, ⟨232, "DU/1999/1062"⟩, ⟨232, "DU/2000/1037"⟩, ⟨232, "DU/2000/1268"⟩, ⟨232, "DU/2000/1315"⟩, ⟨232, "DU/2001/166"⟩, ⟨232, "DU/2001/459"⟩, ⟨233, "DU/1997/938"⟩, ⟨233, "DU/2000/648"⟩, ⟨233, "DU/2000/718"⟩, ⟨233, "DU/2000/1252"⟩, ⟨233, "DU/2001/64"⟩, ⟨234, "DU/1998/887"⟩, ⟨234, "DU/1998/1118"⟩, ⟨234, "DU/1999/228"⟩, ⟨234, "DU/1999/636"⟩, ⟨234, "DU/1999/875"⟩, ⟨234, "DU/1999/1256"⟩, ⟨234, "DU/2000/118"⟩, ⟨234, "DU/2000/1041"⟩, ⟨234, "DU/2000/1104"⟩, ⟨234, "DU/2000/1249"⟩, ⟨234, "DU/2001/64"⟩, ⟨234, "DU/2001/459"⟩, ⟨234, "DU/2001/748"⟩, ⟨235, "DU/2000/136"⟩, ⟨235, "DU/2000/462"⟩, ⟨237, "DU/2001/25"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/1997/883"⟩, ⟨25, "DU/2000/1216"⟩, ⟨25, "DU/2001/1087"⟩, ⟨25, "DU/1999/95"⟩, ⟨25, "DU/2001/247"⟩, ⟨25, "DU/2001/298"⟩, ⟨25, "DU/2001/580"⟩, ⟨90, "DU/1999/95"⟩, ⟨98, "DU/1997/883"⟩, ⟨184, "DU/1999/95"⟩, ⟨191, "DU/1992/16"⟩, ⟨191, "DU/1994/165"⟩, ⟨191, "DU/1996/44"⟩, ⟨191, "DU/1997/153"⟩, ⟨191, "DU/1997/495"⟩, ⟨191, "DU/1997/944"⟩, ⟨191, "DU/1998/1114"⟩, ⟨191, "DU/1999/500"⟩, ⟨191, "DU/2000/1156"⟩, ⟨191, "DU/2001/925"⟩, ⟨191, "DU/1967/220"⟩, ⟨194, "DU/2001/960"⟩, ⟨194, "DU/1974/85"⟩, ⟨195, "DU/2000/855"⟩, ⟨196, "DU/1999/750"⟩, ⟨197, "DU/1994/70"⟩, ⟨197, "DU/1994/509"⟩, ⟨197, "DU/1995/163"⟩, ⟨197, "DU/1997/944"⟩, ⟨197, "DU/1998/1123"⟩, ⟨197, "DU/1985/138"⟩, ⟨198, "DU/1986/180"⟩, ⟨199, "DU/2000/1086"⟩, ⟨200, "DU/2000/1092"⟩, ⟨204, "DU/1996/62"⟩, ⟨204, "DU/1997/685"⟩, ⟨204, "DU/1998/1015"⟩, ⟨204, "DU/1999/483"⟩, ⟨204, "DU/1999/1178"⟩, ⟨204, "DU/2000/819"⟩, ⟨204, "DU/2000/1216"⟩, ⟨204, "DU/2001/424"⟩, ⟨204, "DU/1990/344"⟩, ⟨205, "DU/1991/422"⟩, ⟨205, "DU/1995/17"⟩, ⟨205, "DU/1995/163"⟩, ⟨205, "DU/1997/153"⟩, ⟨209, "DU/1997/885"⟩, ⟨209, "DU/2000/1157"⟩, ⟨209, "DU/2001/452"⟩, ⟨209, "DU/2001/638"⟩, ⟨210, "DU/1995/17"⟩, ⟨210, "DU/1995/163"⟩, ⟨210, "DU/1997/153"⟩, ⟨210, "DU/1997/680"⟩, ⟨211, "DU/1999/572"⟩, ⟨211, "DU/2000/1216"⟩, ⟨211, "DU/1991/442"⟩, ⟨214, "DU/2000/679"⟩, ⟨215, "DU/2001/1079"⟩, ⟨215, "DU/1991/492"⟩, ⟨217, "DU/1997/369"⟩, ⟨218, "DU/1996/283"⟩, ⟨218, "DU/1997/153"⟩, ⟨218, "DU/1997/883"⟩, ⟨218, "DU/2000/5"⟩, ⟨219, "DU/1996/489"⟩, ⟨220, "DU/2001/802"⟩, ⟨220, "DU/1997/117"⟩, ⟨221, "DU/1997/449"⟩, ⟨221, "DU/1998/886"⟩, ⟨221, "DU/1999/483"⟩, ⟨221, "DU/1999/1178"⟩, ⟨224, "DU/2001/298"⟩, ⟨227, "DU/2001/209"⟩, ⟨228, "DU/1997/754"⟩, ⟨228, "DU/1997/945"⟩, ⟨228, "DU/2000/270"⟩, ⟨228, "DU/2000/1191"⟩, ⟨228, "DU/2000/1216"⟩, ⟨232, "DU/1999/95"⟩, ⟨232, "DU/2000/1216"⟩, ⟨232, "DU/2001/475"⟩, ⟨233, "DU/1998/1063"⟩, ⟨234, "DU/1999/802"⟩, ⟨234, "DU/2001/298"⟩, ⟨234, "DU/2001/1080"⟩, ⟨235, "DU/1999/95"⟩, ⟨235, "DU/2001/247"⟩, ⟨235, "DU/2001/298"⟩, ⟨235, "DU/2001/580"⟩, ⟨236, "DU/2000/1319"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1189

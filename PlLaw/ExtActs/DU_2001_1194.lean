import PlLaw.Ext

/-! DU/2001/1194: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1194
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1990/506" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1993/250" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/165" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/329" => .uchylony
  | "DU/1996/34" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/357" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/495" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/414" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1152" => .obowiazujacy
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/1216" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/170" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/500" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/776" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/885" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/96" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1097" => .uchylony
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1127" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1312" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1318" => .obowiazujacy
  | "DU/2000/1323" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/228" => .obowiazujacy
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/26" => .obowiazujacy
  | "DU/2000/291" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/632" => .obowiazujacy
  | "DU/2000/649" => .obowiazujacy
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/991" => .uchylony
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1075" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/21" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/506" => .obowiazujacy
  | "DU/2001/538" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/748" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/925" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | "DU/2001/973" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/759"⟩, ⟨0, "DU/1998/1126"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/239"⟩, ⟨0, "DU/2000/1104"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2000/1320"⟩, ⟨0, "DU/1991/425"⟩, ⟨163, "DU/1999/96"⟩, ⟨163, "DU/2000/136"⟩, ⟨163, "DU/2000/1104"⟩, ⟨163, "DU/2000/1312"⟩, ⟨174, "DU/1998/668"⟩, ⟨174, "DU/1998/1118"⟩, ⟨174, "DU/2000/136"⟩, ⟨174, "DU/2000/239"⟩, ⟨174, "DU/2000/291"⟩, ⟨174, "DU/2000/1323"⟩, ⟨174, "DU/1982/19"⟩, ⟨255, "DU/1992/174"⟩, ⟨255, "DU/1992/254"⟩, ⟨255, "DU/1996/56"⟩, ⟨255, "DU/1996/496"⟩, ⟨255, "DU/1997/31"⟩, ⟨255, "DU/1997/554"⟩, ⟨255, "DU/1997/770"⟩, ⟨255, "DU/1998/961"⟩, ⟨255, "DU/2000/136"⟩, ⟨255, "DU/2001/506"⟩, ⟨255, "DU/2001/877"⟩, ⟨255, "DU/2001/961"⟩, ⟨255, "DU/2001/1189"⟩, ⟨258, "DU/1998/668"⟩, ⟨258, "DU/1998/717"⟩, ⟨258, "DU/1999/1152"⟩, ⟨258, "DU/2000/239"⟩, ⟨258, "DU/2000/1127"⟩, ⟨258, "DU/2000/1268"⟩, ⟨258, "DU/2001/301"⟩, ⟨258, "DU/2001/538"⟩, ⟨258, "DU/2001/1075"⟩, ⟨258, "DU/1974/141"⟩, ⟨269, "DU/1992/254"⟩, ⟨269, "DU/1994/3"⟩, ⟨269, "DU/1994/163"⟩, ⟨269, "DU/1994/591"⟩, ⟨269, "DU/1996/110"⟩, ⟨269, "DU/1997/661"⟩, ⟨269, "DU/1997/770"⟩, ⟨269, "DU/1997/943"⟩, ⟨269, "DU/1998/668"⟩, ⟨269, "DU/1998/1115"⟩, ⟨269, "DU/2000/1268"⟩, ⟨269, "DU/2000/1314"⟩, ⟨269, "DU/2001/924"⟩, ⟨276, "DU/1998/668"⟩, ⟨276, "DU/1998/756"⟩, ⟨276, "DU/1998/1118"⟩, ⟨276, "DU/1999/1001"⟩, ⟨276, "DU/2000/136"⟩, ⟨276, "DU/2000/238"⟩, ⟨276, "DU/2001/748"⟩, ⟨276, "DU/2001/961"⟩, ⟨277, "DU/1992/254"⟩, ⟨277, "DU/1994/150"⟩, ⟨277, "DU/1994/547"⟩, ⟨277, "DU/1995/261"⟩, ⟨277, "DU/1996/460"⟩, ⟨277, "DU/1998/1126"⟩, ⟨277, "DU/2000/136"⟩, ⟨285, "DU/1997/661"⟩, ⟨285, "DU/1997/770"⟩, ⟨286, "DU/1998/668"⟩, ⟨286, "DU/1998/715"⟩, ⟨286, "DU/2000/256"⟩, ⟨287, "DU/1997/557"⟩, ⟨287, "DU/1997/1083"⟩, ⟨287, "DU/1999/931"⟩, ⟨287, "DU/2000/701"⟩, ⟨287, "DU/2000/1268"⟩, ⟨287, "DU/2000/1318"⟩, ⟨287, "DU/2001/1071"⟩, ⟨288, "DU/1997/602"⟩, ⟨288, "DU/1997/779"⟩, ⟨288, "DU/1997/1086"⟩, ⟨288, "DU/1998/668"⟩, ⟨288, "DU/1998/872"⟩, ⟨288, "DU/1999/1216"⟩, ⟨288, "DU/2000/136"⟩, ⟨288, "DU/2000/483"⟩, ⟨288, "DU/2000/649"⟩, ⟨288, "DU/2001/1149"⟩, ⟨288, "DU/2001/1189"⟩, ⟨289, "DU/1998/668"⟩, ⟨289, "DU/2000/1268"⟩, ⟨289, "DU/2000/1314"⟩, ⟨289, "DU/2001/924"⟩, ⟨292, "DU/1997/593"⟩, ⟨292, "DU/1998/668"⟩, ⟨292, "DU/2000/948"⟩, ⟨293, "DU/1997/724"⟩, ⟨293, "DU/1998/668"⟩, ⟨293, "DU/1998/715"⟩, ⟨293, "DU/2000/136"⟩, ⟨296, "DU/1998/872"⟩, ⟨296, "DU/1998/1126"⟩, ⟨296, "DU/2000/70"⟩, ⟨296, "DU/2000/136"⟩, ⟨296, "DU/2000/228"⟩, ⟨296, "DU/2000/239"⟩, ⟨296, "DU/2000/632"⟩, ⟨296, "DU/2000/1041"⟩, ⟨296, "DU/2000/1312"⟩, ⟨296, "DU/2001/497"⟩, ⟨296, "DU/2001/1084"⟩, ⟨297, "DU/1998/887"⟩, ⟨297, "DU/1998/1118"⟩, ⟨297, "DU/1999/228"⟩, ⟨297, "DU/1999/636"⟩, ⟨297, "DU/1999/875"⟩, ⟨297, "DU/1999/1256"⟩, ⟨297, "DU/2000/118"⟩, ⟨297, "DU/2000/1041"⟩, ⟨297, "DU/2000/1104"⟩, ⟨297, "DU/2000/1249"⟩, ⟨297, "DU/2001/64"⟩, ⟨297, "DU/2001/459"⟩, ⟨297, "DU/2001/748"⟩, ⟨297, "DU/2001/1189"⟩, ⟨298, "DU/1998/1118"⟩, ⟨298, "DU/1999/360"⟩, ⟨298, "DU/1999/774"⟩, ⟨298, "DU/1999/801"⟩, ⟨298, "DU/1999/1215"⟩, ⟨298, "DU/2000/26"⟩, ⟨298, "DU/2000/118"⟩, ⟨298, "DU/2000/238"⟩, ⟨298, "DU/2000/678"⟩, ⟨298, "DU/2000/948"⟩, ⟨298, "DU/2001/64"⟩, ⟨298, "DU/2001/924"⟩, ⟨298, "DU/2001/968"⟩, ⟨299, "DU/1999/778"⟩, ⟨299, "DU/1999/1255"⟩, ⟨299, "DU/2001/1116"⟩, ⟨300, "DU/2000/136"⟩, ⟨300, "DU/2000/1041"⟩, ⟨300, "DU/2000/1323"⟩, ⟨301, "DU/2000/239"⟩, ⟨323, "DU/1964/296"⟩, ⟨324, "DU/2000/239"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/329"⟩, ⟨0, "DU/1997/153"⟩, ⟨0, "DU/2000/550"⟩, ⟨174, "DU/1997/357"⟩, ⟨255, "DU/1992/16"⟩, ⟨255, "DU/1994/165"⟩, ⟨255, "DU/1996/44"⟩, ⟨255, "DU/1997/153"⟩, ⟨255, "DU/1997/495"⟩, ⟨255, "DU/1997/944"⟩, ⟨255, "DU/1998/1114"⟩, ⟨255, "DU/1999/500"⟩, ⟨255, "DU/2000/1156"⟩, ⟨255, "DU/2001/925"⟩, ⟨255, "DU/1967/220"⟩, ⟨258, "DU/1998/94"⟩, ⟨258, "DU/2000/489"⟩, ⟨258, "DU/2001/84"⟩, ⟨269, "DU/1990/385"⟩, ⟨269, "DU/1992/314"⟩, ⟨269, "DU/1994/509"⟩, ⟨269, "DU/1996/34"⟩, ⟨269, "DU/1997/153"⟩, ⟨269, "DU/1997/590"⟩, ⟨269, "DU/1998/310"⟩, ⟨269, "DU/2001/1193"⟩, ⟨276, "DU/1998/414"⟩, ⟨276, "DU/1999/170"⟩, ⟨276, "DU/1999/885"⟩, ⟨276, "DU/2001/973"⟩, ⟨276, "DU/1990/506"⟩, ⟨277, "DU/1994/368"⟩, ⟨285, "DU/1993/250"⟩, ⟨285, "DU/1994/96"⟩, ⟨285, "DU/1999/776"⟩, ⟨285, "DU/2000/489"⟩, ⟨285, "DU/2000/991"⟩, ⟨286, "DU/1997/468"⟩, ⟨286, "DU/2000/1097"⟩, ⟨288, "DU/2001/298"⟩, ⟨289, "DU/1997/590"⟩, ⟨292, "DU/2001/634"⟩, ⟨293, "DU/2001/21"⟩, ⟨297, "DU/1999/802"⟩, ⟨297, "DU/2001/298"⟩, ⟨297, "DU/2001/1080"⟩, ⟨298, "DU/2001/298"⟩, ⟨299, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1194

import PlLaw.Ext

/-! DU/2001/1149: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1149
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/116" => .uchylony
  | "DU/1971/117" => .uchylony
  | "DU/1971/118" => .uchylony
  | "DU/1974/142" => .obowiazujacy
  | "DU/1975/234" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/291" => .uchylony
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/137" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/475" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/556" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1064" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1216" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/180" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/526" => .uchylony
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1092" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/5" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/551" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/649" => .obowiazujacy
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/465" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/498" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1972/312"⟩, ⟨5, "DU/1975/234"⟩, ⟨5, "DU/1982/125"⟩, ⟨5, "DU/1983/203"⟩, ⟨5, "DU/1985/100"⟩, ⟨5, "DU/1986/193"⟩, ⟨5, "DU/1988/135"⟩, ⟨5, "DU/1989/180"⟩, ⟨5, "DU/1990/121"⟩, ⟨5, "DU/1990/251"⟩, ⟨5, "DU/1990/422"⟩, ⟨5, "DU/1991/131"⟩, ⟨5, "DU/1991/419"⟩, ⟨5, "DU/1992/101"⟩, ⟨5, "DU/1995/475"⟩, ⟨5, "DU/1997/272"⟩, ⟨5, "DU/1997/779"⟩, ⟨5, "DU/1998/717"⟩, ⟨6, "DU/1985/100"⟩, ⟨6, "DU/1997/602"⟩, ⟨7, "DU/1972/312"⟩, ⟨7, "DU/1974/142"⟩, ⟨7, "DU/1989/192"⟩, ⟨7, "DU/1990/251"⟩, ⟨7, "DU/1991/131"⟩, ⟨7, "DU/1998/717"⟩, ⟨11, "DU/1999/360"⟩, ⟨11, "DU/1999/778"⟩, ⟨11, "DU/1999/1255"⟩, ⟨11, "DU/2000/69"⟩, ⟨11, "DU/2000/136"⟩, ⟨11, "DU/2000/1041"⟩, ⟨11, "DU/2000/1315"⟩, ⟨11, "DU/2001/497"⟩, ⟨11, "DU/2001/961"⟩, ⟨11, "DU/2001/1070"⟩, ⟨11, "DU/2001/1116"⟩, ⟨18, "DU/1971/114"⟩, ⟨18, "DU/1982/125"⟩, ⟨18, "DU/1983/203"⟩, ⟨18, "DU/1985/60"⟩, ⟨18, "DU/1985/100"⟩, ⟨18, "DU/1986/193"⟩, ⟨18, "DU/1988/135"⟩, ⟨18, "DU/1989/180"⟩, ⟨18, "DU/1990/422"⟩, ⟨18, "DU/1992/101"⟩, ⟨18, "DU/1994/600"⟩, ⟨18, "DU/1995/29"⟩, ⟨18, "DU/1995/310"⟩, ⟨18, "DU/1997/349"⟩, ⟨18, "DU/1997/539"⟩, ⟨18, "DU/1997/602"⟩, ⟨18, "DU/1997/661"⟩, ⟨18, "DU/1997/724"⟩, ⟨18, "DU/1997/779"⟩, ⟨18, "DU/1997/884"⟩, ⟨18, "DU/1998/717"⟩, ⟨18, "DU/1999/931"⟩, ⟨18, "DU/2000/1228"⟩, ⟨19, "DU/1996/367"⟩, ⟨19, "DU/1997/471"⟩, ⟨19, "DU/1997/604"⟩, ⟨19, "DU/1997/679"⟩, ⟨19, "DU/1997/769"⟩, ⟨19, "DU/1997/782"⟩, ⟨19, "DU/1998/607"⟩, ⟨19, "DU/1998/1118"⟩, ⟨19, "DU/1999/180"⟩, ⟨19, "DU/1999/636"⟩, ⟨19, "DU/1999/853"⟩, ⟨19, "DU/1999/931"⟩, ⟨19, "DU/1999/1255"⟩, ⟨19, "DU/2000/551"⟩, ⟨19, "DU/2000/580"⟩, ⟨19, "DU/2000/678"⟩, ⟨19, "DU/2000/1193"⟩, ⟨19, "DU/2000/1268"⟩, ⟨19, "DU/2000/1314"⟩, ⟨20, "DU/2001/465"⟩, ⟨20, "DU/2001/877"⟩, ⟨20, "DU/2001/1084"⟩, ⟨20, "DU/1990/179"⟩, ⟨27, "DU/1999/548"⟩, ⟨27, "DU/1999/1255"⟩, ⟨27, "DU/2001/877"⟩, ⟨32, "DU/1990/462"⟩, ⟨32, "DU/1992/254"⟩, ⟨32, "DU/1993/52"⟩, ⟨32, "DU/1994/214"⟩, ⟨32, "DU/1995/515"⟩, ⟨32, "DU/1996/496"⟩, ⟨32, "DU/1996/583"⟩, ⟨32, "DU/1997/554"⟩, ⟨32, "DU/1997/770"⟩, ⟨32, "DU/1999/1255"⟩, ⟨32, "DU/2001/498"⟩, ⟨36, "DU/1996/496"⟩, ⟨36, "DU/1997/554"⟩, ⟨36, "DU/1999/1255"⟩, ⟨36, "DU/2001/877"⟩, ⟨40, "DU/1997/555"⟩, ⟨40, "DU/1999/931"⟩, ⟨40, "DU/2000/580"⟩, ⟨40, "DU/2000/717"⟩, ⟨40, "DU/2000/1027"⟩, ⟨40, "DU/2001/1071"⟩, ⟨47, "DU/1997/556"⟩, ⟨47, "DU/1997/1083"⟩, ⟨47, "DU/2000/717"⟩, ⟨48, "DU/1997/602"⟩, ⟨48, "DU/1997/779"⟩, ⟨48, "DU/1997/1086"⟩, ⟨48, "DU/1998/668"⟩, ⟨48, "DU/1998/872"⟩, ⟨48, "DU/1999/1216"⟩, ⟨48, "DU/2000/136"⟩, ⟨48, "DU/2000/483"⟩, ⟨48, "DU/2000/649"⟩, ⟨51, "DU/1998/668"⟩, ⟨51, "DU/2001/465"⟩, ⟨52, "DU/1999/930"⟩, ⟨52, "DU/2000/703"⟩, ⟨52, "DU/2000/717"⟩, ⟨52, "DU/2001/82"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1971/116"⟩, ⟨5, "DU/1975/91"⟩, ⟨5, "DU/1982/291"⟩, ⟨5, "DU/1983/35"⟩, ⟨5, "DU/1994/96"⟩, ⟨5, "DU/1997/643"⟩, ⟨6, "DU/1971/117"⟩, ⟨6, "DU/1991/321"⟩, ⟨7, "DU/1971/118"⟩, ⟨7, "DU/1975/91"⟩, ⟨7, "DU/1982/291"⟩, ⟨7, "DU/1994/96"⟩, ⟨11, "DU/1998/1014"⟩, ⟨11, "DU/1999/485"⟩, ⟨11, "DU/2000/550"⟩, ⟨11, "DU/2000/1251"⟩, ⟨11, "DU/2001/499"⟩, ⟨11, "DU/2001/1082"⟩, ⟨18, "DU/1981/124"⟩, ⟨18, "DU/1983/35"⟩, ⟨18, "DU/1984/275"⟩, ⟨18, "DU/1988/324"⟩, ⟨18, "DU/1990/297"⟩, ⟨18, "DU/1990/504"⟩, ⟨18, "DU/1991/332"⟩, ⟨18, "DU/1991/408"⟩, ⟨18, "DU/1997/369"⟩, ⟨18, "DU/1997/677"⟩, ⟨18, "DU/1997/942"⟩, ⟨18, "DU/1999/1178"⟩, ⟨18, "DU/2000/271"⟩, ⟨18, "DU/2000/852"⟩, ⟨18, "DU/2000/855"⟩, ⟨18, "DU/2001/1081"⟩, ⟨19, "DU/1994/25"⟩, ⟨19, "DU/1994/355"⟩, ⟨19, "DU/1994/421"⟩, ⟨19, "DU/1994/509"⟩, ⟨19, "DU/1995/163"⟩, ⟨19, "DU/1995/406"⟩, ⟨19, "DU/1997/751"⟩, ⟨19, "DU/1997/882"⟩, ⟨19, "DU/1998/1064"⟩, ⟨19, "DU/1985/137"⟩, ⟨20, "DU/2000/1092"⟩, ⟨27, "DU/1999/526"⟩, ⟨27, "DU/2000/852"⟩, ⟨27, "DU/1990/180"⟩, ⟨32, "DU/1991/422"⟩, ⟨32, "DU/1995/17"⟩, ⟨32, "DU/1995/163"⟩, ⟨32, "DU/1997/153"⟩, ⟨36, "DU/1996/283"⟩, ⟨36, "DU/1997/153"⟩, ⟨36, "DU/1997/883"⟩, ⟨36, "DU/2000/5"⟩, ⟨40, "DU/2000/852"⟩, ⟨48, "DU/2001/298"⟩, ⟨51, "DU/1997/680"⟩, ⟨53, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1149

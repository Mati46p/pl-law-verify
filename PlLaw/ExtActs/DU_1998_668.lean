import PlLaw.Ext

/-! DU/1998/668: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_668
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1933/162" => .uchylony
  | "DU/1933/311" => .obowiazujacy
  | "DU/1939/419" => .uchylony
  | "DU/1949/297" => .uchylony
  | "DU/1956/254" => .uchylony
  | "DU/1957/137" => .obowiazujacy
  | "DU/1958/39" => .uchylony
  | "DU/1959/170" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1960/67" => .obowiazujacy
  | "DU/1962/153" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1962/49" => .uchylony
  | "DU/1963/116" => .uchylony
  | "DU/1963/279" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1965/102" => .uchylony
  | "DU/1970/137" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/230" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/58" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/146" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/217" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1982/52" => .uchylony
  | "DU/1982/80" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/127" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1990/506" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/178" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/272" => .uchylony
  | "DU/1991/28" => .uchylony
  | "DU/1991/287" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/2" => .uchylony
  | "DU/1994/323" => .obowiazujacy
  | "DU/1994/324" => .obowiazujacy
  | "DU/1994/363" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1995/479" => .obowiazujacy
  | "DU/1995/480" => .obowiazujacy
  | "DU/1995/481" => .obowiazujacy
  | "DU/1995/482" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/724" => .uchylony
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/3" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1996/495" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/251" => .obowiazujacy
  | "DU/1997/252" => .obowiazujacy
  | "DU/1997/253" => .obowiazujacy
  | "DU/1997/254" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/591" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/774" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1997/781" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1920/178"⟩, ⟨12, "DU/1933/311"⟩, ⟨49, "DU/1957/137"⟩, ⟨52, "DU/1960/168"⟩, ⟨59, "DU/1959/62"⟩, ⟨62, "DU/1997/741"⟩, ⟨106, "DU/1960/67"⟩, ⟨135, "DU/1997/741"⟩, ⟨174, "DU/1964/93"⟩, ⟨183, "DU/1964/296"⟩, ⟨205, "DU/1974/117"⟩, ⟨207, "DU/1974/141"⟩, ⟨373, "DU/1981/58"⟩, ⟨380, "DU/1982/19"⟩, ⟨401, "DU/1982/80"⟩, ⟨410, "DU/1982/124"⟩, ⟨414, "DU/1982/145"⟩, ⟨419, "DU/1982/147"⟩, ⟨423, "DU/1982/217"⟩, ⟨425, "DU/1982/230"⟩, ⟨460, "DU/1983/173"⟩, ⟨470, "DU/1984/272"⟩, ⟨473, "DU/1985/49"⟩, ⟨488, "DU/1985/60"⟩, ⟨543, "DU/1985/91"⟩, ⟨578, "DU/1987/123"⟩, ⟨595, "DU/1989/104"⟩, ⟨607, "DU/1989/154"⟩, ⟨620, "DU/1989/163"⟩, ⟨650, "DU/1960/168"⟩, ⟨702, "DU/1990/179"⟩, ⟨814, "DU/1991/24"⟩, ⟨821, "DU/1991/27"⟩, ⟨831, "DU/1991/31"⟩, ⟨832, "DU/1991/75"⟩, ⟨841, "DU/1991/179"⟩, ⟨849, "DU/1991/287"⟩, ⟨856, "DU/1991/335"⟩, ⟨868, "DU/1960/168"⟩, ⟨877, "DU/1991/351"⟩, ⟨885, "DU/1991/400"⟩, ⟨924, "DU/1991/444"⟩, ⟨962, "DU/1960/168"⟩, ⟨987, "DU/1991/464"⟩, ⟨992, "DU/1991/493"⟩, ⟨1008, "DU/1981/122"⟩, ⟨1025, "DU/1993/211"⟩, ⟨1063, "DU/1994/323"⟩, ⟨1069, "DU/1994/324"⟩, ⟨1072, "DU/1994/363"⟩, ⟨1078, "DU/1994/414"⟩, ⟨1147, "DU/1960/168"⟩, ⟨1196, "DU/1960/168"⟩, ⟨1210, "DU/1994/535"⟩, ⟨1214, "DU/1994/591"⟩, ⟨1219, "DU/1994/600"⟩, ⟨1223, "DU/1994/627"⟩, ⟨1278, "DU/1995/78"⟩, ⟨1286, "DU/1995/433"⟩, ⟨1309, "DU/1995/479"⟩, ⟨1312, "DU/1995/480"⟩, ⟨1315, "DU/1995/481"⟩, ⟨1318, "DU/1995/482"⟩, ⟨1346, "DU/1960/168"⟩, ⟨1352, "DU/1995/713"⟩, ⟨1365, "DU/1960/168"⟩, ⟨1370, "DU/1996/3"⟩, ⟨1384, "DU/1996/561"⟩, ⟨1385, "DU/1997/24"⟩, ⟨1397, "DU/1997/152"⟩, ⟨1404, "DU/1997/43"⟩, ⟨1409, "DU/1974/141"⟩, ⟨1413, "DU/1997/251"⟩, ⟨1414, "DU/1997/252"⟩, ⟨1417, "DU/1997/253"⟩, ⟨1420, "DU/1997/254"⟩, ⟨1423, "DU/1997/348"⟩, ⟨1474, "DU/1960/168"⟩, ⟨1482, "DU/1997/602"⟩, ⟨1523, "DU/1997/539"⟩, ⟨1561, "DU/1997/593"⟩, ⟨1586, "DU/1997/604"⟩, ⟨1594, "DU/1997/724"⟩, ⟨1603, "DU/1997/741"⟩, ⟨1643, "DU/1997/776"⟩, ⟨1700, "DU/1997/934"⟩, ⟨1705, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1933/162"⟩, ⟨15, "DU/1939/419"⟩, ⟨31, "DU/1949/297"⟩, ⟨47, "DU/1956/254"⟩, ⟨50, "DU/1958/39"⟩, ⟨98, "DU/1959/170"⟩, ⟨113, "DU/1962/48"⟩, ⟨135, "DU/1985/99"⟩, ⟨147, "DU/1962/49"⟩, ⟨161, "DU/1962/153"⟩, ⟨162, "DU/1963/116"⟩, ⟨172, "DU/1963/279"⟩, ⟨185, "DU/1965/102"⟩, ⟨186, "DU/1970/137"⟩, ⟨198, "DU/1970/245"⟩, ⟨204, "DU/1974/85"⟩, ⟨210, "DU/1974/157"⟩, ⟨211, "DU/1974/230"⟩, ⟨289, "DU/1980/6"⟩, ⟨400, "DU/1982/52"⟩, ⟨420, "DU/1982/146"⟩, ⟨424, "DU/1982/228"⟩, ⟨441, "DU/1982/267"⟩, ⟨565, "DU/1986/202"⟩, ⟨579, "DU/1987/127"⟩, ⟨599, "DU/1989/158"⟩, ⟨677, "DU/1990/88"⟩, ⟨772, "DU/1990/385"⟩, ⟨781, "DU/1990/506"⟩, ⟨826, "DU/1991/28"⟩, ⟨836, "DU/1991/178"⟩, ⟨848, "DU/1991/272"⟩, ⟨910, "DU/1991/408"⟩, ⟨950, "DU/1991/452"⟩, ⟨967, "DU/1991/492"⟩, ⟨1021, "DU/1962/48"⟩, ⟨1026, "DU/1994/1"⟩, ⟨1040, "DU/1994/2"⟩, ⟨1041, "DU/1994/96"⟩, ⟨1166, "DU/1994/415"⟩, ⟨1229, "DU/1995/17"⟩, ⟨1245, "DU/1995/1"⟩, ⟨1300, "DU/1995/420"⟩, ⟨1321, "DU/1995/474"⟩, ⟨1331, "DU/1995/446"⟩, ⟨1360, "DU/1995/724"⟩, ⟨1371, "DU/1996/113"⟩, ⟨1382, "DU/1996/410"⟩, ⟨1383, "DU/1996/495"⟩, ⟨1410, "DU/1997/117"⟩, ⟨1448, "DU/1997/468"⟩, ⟨1462, "DU/1997/369"⟩, ⟨1500, "DU/1997/739"⟩, ⟨1505, "DU/1997/590"⟩, ⟨1536, "DU/1997/592"⟩, ⟨1577, "DU/1997/591"⟩, ⟨1589, "DU/1997/774"⟩, ⟨1640, "DU/1997/680"⟩, ⟨1701, "DU/1997/780"⟩, ⟨1728, "DU/1997/942"⟩, ⟨1749, "DU/1997/781"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_668

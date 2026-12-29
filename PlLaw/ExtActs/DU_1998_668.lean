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
  | "DU/1960/67" => .obowiazujacy
  | "DU/1962/153" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1962/49" => .uchylony
  | "DU/1963/116" => .uchylony
  | "DU/1963/169" => .obowiazujacy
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
  | "DU/1975/105" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1980/6" => .uchylony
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
def okRefs : List ExtRef := [⟨0, "DU/1920/178"⟩, ⟨12, "DU/1933/311"⟩, ⟨49, "DU/1957/137"⟩, ⟨57, "DU/1959/62"⟩, ⟨60, "DU/1997/741"⟩, ⟨104, "DU/1960/67"⟩, ⟨117, "DU/1997/741"⟩, ⟨134, "DU/1963/169"⟩, ⟨145, "DU/1964/93"⟩, ⟨154, "DU/1964/296"⟩, ⟨169, "DU/1974/117"⟩, ⟨171, "DU/1974/141"⟩, ⟨298, "DU/1981/58"⟩, ⟨305, "DU/1982/19"⟩, ⟨326, "DU/1982/80"⟩, ⟨335, "DU/1982/124"⟩, ⟨339, "DU/1982/145"⟩, ⟨344, "DU/1982/147"⟩, ⟨348, "DU/1982/217"⟩, ⟨350, "DU/1982/230"⟩, ⟨385, "DU/1983/173"⟩, ⟨395, "DU/1984/272"⟩, ⟨398, "DU/1985/49"⟩, ⟨409, "DU/1985/60"⟩, ⟨414, "DU/1985/91"⟩, ⟨449, "DU/1987/123"⟩, ⟨466, "DU/1989/104"⟩, ⟨478, "DU/1989/154"⟩, ⟨491, "DU/1989/163"⟩, ⟨539, "DU/1990/179"⟩, ⟨634, "DU/1991/24"⟩, ⟨641, "DU/1991/27"⟩, ⟨651, "DU/1991/31"⟩, ⟨652, "DU/1991/75"⟩, ⟨661, "DU/1991/179"⟩, ⟨671, "DU/1991/287"⟩, ⟨678, "DU/1991/335"⟩, ⟨703, "DU/1991/351"⟩, ⟨705, "DU/1991/400"⟩, ⟨726, "DU/1991/444"⟩, ⟨776, "DU/1991/464"⟩, ⟨781, "DU/1991/493"⟩, ⟨814, "DU/1993/211"⟩, ⟨839, "DU/1994/323"⟩, ⟨845, "DU/1994/324"⟩, ⟨848, "DU/1994/363"⟩, ⟨854, "DU/1994/414"⟩, ⟨921, "DU/1994/535"⟩, ⟨925, "DU/1994/591"⟩, ⟨930, "DU/1994/600"⟩, ⟨934, "DU/1994/627"⟩, ⟨962, "DU/1995/78"⟩, ⟨970, "DU/1995/433"⟩, ⟨993, "DU/1995/479"⟩, ⟨996, "DU/1995/480"⟩, ⟨999, "DU/1995/481"⟩, ⟨1002, "DU/1995/482"⟩, ⟨1016, "DU/1995/713"⟩, ⟨1034, "DU/1996/3"⟩, ⟨1048, "DU/1996/561"⟩, ⟨1049, "DU/1997/24"⟩, ⟨1061, "DU/1997/152"⟩, ⟨1068, "DU/1997/43"⟩, ⟨1073, "DU/1974/141"⟩, ⟨1077, "DU/1997/251"⟩, ⟨1078, "DU/1997/252"⟩, ⟨1081, "DU/1997/253"⟩, ⟨1084, "DU/1997/254"⟩, ⟨1087, "DU/1997/348"⟩, ⟨1139, "DU/1997/602"⟩, ⟨1179, "DU/1997/539"⟩, ⟨1210, "DU/1997/593"⟩, ⟨1228, "DU/1997/604"⟩, ⟨1236, "DU/1997/724"⟩, ⟨1245, "DU/1997/741"⟩, ⟨1277, "DU/1997/776"⟩, ⟨1334, "DU/1997/934"⟩, ⟨1339, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1933/162"⟩, ⟨15, "DU/1939/419"⟩, ⟨31, "DU/1949/297"⟩, ⟨47, "DU/1956/254"⟩, ⟨50, "DU/1958/39"⟩, ⟨96, "DU/1959/170"⟩, ⟨111, "DU/1962/48"⟩, ⟨117, "DU/1985/99"⟩, ⟨118, "DU/1962/49"⟩, ⟨130, "DU/1962/153"⟩, ⟨133, "DU/1963/116"⟩, ⟨143, "DU/1963/279"⟩, ⟨156, "DU/1965/102"⟩, ⟨157, "DU/1970/137"⟩, ⟨162, "DU/1970/245"⟩, ⟨168, "DU/1974/85"⟩, ⟨174, "DU/1974/157"⟩, ⟨175, "DU/1974/230"⟩, ⟨249, "DU/1975/105"⟩, ⟨252, "DU/1976/235"⟩, ⟨253, "DU/1980/6"⟩, ⟨325, "DU/1982/52"⟩, ⟨345, "DU/1982/146"⟩, ⟨349, "DU/1982/228"⟩, ⟨366, "DU/1982/267"⟩, ⟨436, "DU/1986/202"⟩, ⟨450, "DU/1987/127"⟩, ⟨470, "DU/1989/158"⟩, ⟨528, "DU/1990/88"⟩, ⟨619, "DU/1990/385"⟩, ⟨628, "DU/1990/506"⟩, ⟨646, "DU/1991/28"⟩, ⟨656, "DU/1991/178"⟩, ⟨668, "DU/1991/272"⟩, ⟨720, "DU/1991/408"⟩, ⟨742, "DU/1991/452"⟩, ⟨756, "DU/1991/492"⟩, ⟨815, "DU/1994/1"⟩, ⟨829, "DU/1994/2"⟩, ⟨830, "DU/1994/96"⟩, ⟨869, "DU/1994/415"⟩, ⟨940, "DU/1995/17"⟩, ⟨956, "DU/1995/1"⟩, ⟨984, "DU/1995/420"⟩, ⟨1005, "DU/1995/474"⟩, ⟨1010, "DU/1995/446"⟩, ⟨1024, "DU/1995/724"⟩, ⟨1035, "DU/1996/113"⟩, ⟨1046, "DU/1996/410"⟩, ⟨1047, "DU/1996/495"⟩, ⟨1074, "DU/1997/117"⟩, ⟨1111, "DU/1997/468"⟩, ⟨1125, "DU/1997/369"⟩, ⟨1157, "DU/1997/739"⟩, ⟨1162, "DU/1997/590"⟩, ⟨1185, "DU/1997/592"⟩, ⟨1226, "DU/1997/591"⟩, ⟨1231, "DU/1997/774"⟩, ⟨1274, "DU/1997/680"⟩, ⟨1335, "DU/1997/780"⟩, ⟨1361, "DU/1997/942"⟩, ⟨1375, "DU/1997/781"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_668

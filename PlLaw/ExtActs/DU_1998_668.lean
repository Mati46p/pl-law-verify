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
def okRefs : List ExtRef := [⟨0, "DU/1920/178"⟩, ⟨12, "DU/1933/311"⟩, ⟨49, "DU/1957/137"⟩, ⟨57, "DU/1959/62"⟩, ⟨60, "DU/1997/741"⟩, ⟨104, "DU/1960/67"⟩, ⟨117, "DU/1997/741"⟩, ⟨132, "DU/1963/169"⟩, ⟨143, "DU/1964/93"⟩, ⟨152, "DU/1964/296"⟩, ⟨167, "DU/1974/117"⟩, ⟨169, "DU/1974/141"⟩, ⟨296, "DU/1981/58"⟩, ⟨303, "DU/1982/19"⟩, ⟨324, "DU/1982/80"⟩, ⟨333, "DU/1982/124"⟩, ⟨337, "DU/1982/145"⟩, ⟨342, "DU/1982/147"⟩, ⟨346, "DU/1982/217"⟩, ⟨348, "DU/1982/230"⟩, ⟨383, "DU/1983/173"⟩, ⟨393, "DU/1984/272"⟩, ⟨396, "DU/1985/49"⟩, ⟨407, "DU/1985/60"⟩, ⟨412, "DU/1985/91"⟩, ⟨447, "DU/1987/123"⟩, ⟨464, "DU/1989/104"⟩, ⟨476, "DU/1989/154"⟩, ⟨489, "DU/1989/163"⟩, ⟨537, "DU/1990/179"⟩, ⟨630, "DU/1991/24"⟩, ⟨637, "DU/1991/27"⟩, ⟨647, "DU/1991/31"⟩, ⟨648, "DU/1991/75"⟩, ⟨657, "DU/1991/179"⟩, ⟨665, "DU/1991/287"⟩, ⟨672, "DU/1991/335"⟩, ⟨693, "DU/1991/351"⟩, ⟨695, "DU/1991/400"⟩, ⟨716, "DU/1991/444"⟩, ⟨766, "DU/1991/464"⟩, ⟨771, "DU/1991/493"⟩, ⟨804, "DU/1993/211"⟩, ⟨829, "DU/1994/323"⟩, ⟨835, "DU/1994/324"⟩, ⟨838, "DU/1994/363"⟩, ⟨844, "DU/1994/414"⟩, ⟨903, "DU/1994/535"⟩, ⟨907, "DU/1994/591"⟩, ⟨912, "DU/1994/600"⟩, ⟨916, "DU/1994/627"⟩, ⟨944, "DU/1995/78"⟩, ⟨952, "DU/1995/433"⟩, ⟨975, "DU/1995/479"⟩, ⟨978, "DU/1995/480"⟩, ⟨981, "DU/1995/481"⟩, ⟨984, "DU/1995/482"⟩, ⟨998, "DU/1995/713"⟩, ⟨1016, "DU/1996/3"⟩, ⟨1030, "DU/1996/561"⟩, ⟨1031, "DU/1997/24"⟩, ⟨1043, "DU/1997/152"⟩, ⟨1050, "DU/1997/43"⟩, ⟨1055, "DU/1974/141"⟩, ⟨1059, "DU/1997/251"⟩, ⟨1060, "DU/1997/252"⟩, ⟨1063, "DU/1997/253"⟩, ⟨1066, "DU/1997/254"⟩, ⟨1069, "DU/1997/348"⟩, ⟨1121, "DU/1997/602"⟩, ⟨1161, "DU/1997/539"⟩, ⟨1192, "DU/1997/593"⟩, ⟨1210, "DU/1997/604"⟩, ⟨1218, "DU/1997/724"⟩, ⟨1227, "DU/1997/741"⟩, ⟨1259, "DU/1997/776"⟩, ⟨1316, "DU/1997/934"⟩, ⟨1321, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1933/162"⟩, ⟨15, "DU/1939/419"⟩, ⟨31, "DU/1949/297"⟩, ⟨47, "DU/1956/254"⟩, ⟨50, "DU/1958/39"⟩, ⟨96, "DU/1959/170"⟩, ⟨111, "DU/1962/48"⟩, ⟨117, "DU/1985/99"⟩, ⟨118, "DU/1962/49"⟩, ⟨130, "DU/1962/153"⟩, ⟨131, "DU/1963/116"⟩, ⟨141, "DU/1963/279"⟩, ⟨154, "DU/1965/102"⟩, ⟨155, "DU/1970/137"⟩, ⟨160, "DU/1970/245"⟩, ⟨166, "DU/1974/85"⟩, ⟨172, "DU/1974/157"⟩, ⟨173, "DU/1974/230"⟩, ⟨247, "DU/1975/105"⟩, ⟨250, "DU/1976/235"⟩, ⟨251, "DU/1980/6"⟩, ⟨323, "DU/1982/52"⟩, ⟨343, "DU/1982/146"⟩, ⟨347, "DU/1982/228"⟩, ⟨364, "DU/1982/267"⟩, ⟨434, "DU/1986/202"⟩, ⟨448, "DU/1987/127"⟩, ⟨468, "DU/1989/158"⟩, ⟨526, "DU/1990/88"⟩, ⟨615, "DU/1990/385"⟩, ⟨624, "DU/1990/506"⟩, ⟨642, "DU/1991/28"⟩, ⟨652, "DU/1991/178"⟩, ⟨664, "DU/1991/272"⟩, ⟨710, "DU/1991/408"⟩, ⟨732, "DU/1991/452"⟩, ⟨746, "DU/1991/492"⟩, ⟨805, "DU/1994/1"⟩, ⟨819, "DU/1994/2"⟩, ⟨820, "DU/1994/96"⟩, ⟨859, "DU/1994/415"⟩, ⟨922, "DU/1995/17"⟩, ⟨938, "DU/1995/1"⟩, ⟨966, "DU/1995/420"⟩, ⟨987, "DU/1995/474"⟩, ⟨992, "DU/1995/446"⟩, ⟨1006, "DU/1995/724"⟩, ⟨1017, "DU/1996/113"⟩, ⟨1028, "DU/1996/410"⟩, ⟨1029, "DU/1996/495"⟩, ⟨1056, "DU/1997/117"⟩, ⟨1093, "DU/1997/468"⟩, ⟨1107, "DU/1997/369"⟩, ⟨1139, "DU/1997/739"⟩, ⟨1144, "DU/1997/590"⟩, ⟨1167, "DU/1997/592"⟩, ⟨1208, "DU/1997/591"⟩, ⟨1213, "DU/1997/774"⟩, ⟨1256, "DU/1997/680"⟩, ⟨1317, "DU/1997/780"⟩, ⟨1343, "DU/1997/942"⟩, ⟨1357, "DU/1997/781"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_668

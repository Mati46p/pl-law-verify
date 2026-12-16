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
  | "DU/1959/170" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1960/67" => .obowiazujacy
  | "DU/1962/153" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1962/49" => .uchylony
  | "DU/1963/116" => .uchylony
  | "DU/1963/169" => .obowiazujacy
  | "DU/1963/279" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1970/137" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1975/105" => .uchylony
  | "DU/1981/58" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/146" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1982/52" => .uchylony
  | "DU/1982/80" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/127" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1990/95" => .obowiazujacy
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
  | "DU/1994/96" => .uchylony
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
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1920/178"⟩, ⟨21, "DU/1933/311"⟩, ⟨75, "DU/1957/137"⟩, ⟨98, "DU/1960/168"⟩, ⟨99, "DU/1959/62"⟩, ⟨106, "DU/1997/741"⟩, ⟨152, "DU/1960/67"⟩, ⟨200, "DU/1997/741"⟩, ⟨236, "DU/1963/169"⟩, ⟨285, "DU/1964/93"⟩, ⟨294, "DU/1964/296"⟩, ⟨327, "DU/1974/117"⟩, ⟨335, "DU/1974/141"⟩, ⟨519, "DU/1991/335"⟩, ⟨529, "DU/1981/58"⟩, ⟨536, "DU/1982/19"⟩, ⟨556, "DU/1974/141"⟩, ⟨581, "DU/1982/80"⟩, ⟨590, "DU/1982/124"⟩, ⟨594, "DU/1982/145"⟩, ⟨599, "DU/1982/147"⟩, ⟨646, "DU/1983/173"⟩, ⟨656, "DU/1984/272"⟩, ⟨678, "DU/1985/49"⟩, ⟨693, "DU/1960/168"⟩, ⟨715, "DU/1985/60"⟩, ⟨785, "DU/1985/91"⟩, ⟨825, "DU/1987/123"⟩, ⟨843, "DU/1989/104"⟩, ⟨856, "DU/1989/154"⟩, ⟨869, "DU/1989/163"⟩, ⟨914, "DU/1997/741"⟩, ⟨1039, "DU/1990/179"⟩, ⟨1196, "DU/1991/24"⟩, ⟨1203, "DU/1991/27"⟩, ⟨1213, "DU/1991/31"⟩, ⟨1214, "DU/1991/75"⟩, ⟨1234, "DU/1991/179"⟩, ⟨1242, "DU/1991/287"⟩, ⟨1249, "DU/1991/335"⟩, ⟨1281, "DU/1991/351"⟩, ⟨1307, "DU/1991/400"⟩, ⟨1336, "DU/1991/351"⟩, ⟨1403, "DU/1991/444"⟩, ⟨1523, "DU/1993/211"⟩, ⟨1569, "DU/1994/323"⟩, ⟨1575, "DU/1994/324"⟩, ⟨1578, "DU/1994/363"⟩, ⟨1584, "DU/1994/414"⟩, ⟨1777, "DU/1994/535"⟩, ⟨1797, "DU/1997/741"⟩, ⟨1929, "DU/1995/78"⟩, ⟨1937, "DU/1995/433"⟩, ⟨1960, "DU/1995/479"⟩, ⟨1963, "DU/1995/480"⟩, ⟨1966, "DU/1995/481"⟩, ⟨1969, "DU/1995/482"⟩, ⟨2015, "DU/1995/713"⟩, ⟨2045, "DU/1996/3"⟩, ⟨2063, "DU/1996/561"⟩, ⟨2065, "DU/1997/24"⟩, ⟨2079, "DU/1997/152"⟩, ⟨2086, "DU/1997/43"⟩, ⟨2090, "DU/1990/95"⟩, ⟨2102, "DU/1964/93"⟩, ⟨2106, "DU/1974/141"⟩, ⟨2111, "DU/1997/251"⟩, ⟨2112, "DU/1997/252"⟩, ⟨2115, "DU/1997/253"⟩, ⟨2118, "DU/1997/254"⟩, ⟨2121, "DU/1997/348"⟩, ⟨2198, "DU/1960/168"⟩, ⟨2210, "DU/1997/602"⟩, ⟨2261, "DU/1997/539"⟩, ⟨2304, "DU/1997/593"⟩, ⟨2323, "DU/1974/141"⟩, ⟨2342, "DU/1997/604"⟩, ⟨2357, "DU/1997/724"⟩, ⟨2366, "DU/1997/741"⟩, ⟨2462, "DU/1997/776"⟩, ⟨2516, "DU/1997/934"⟩, ⟨2527, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1933/162"⟩, ⟨25, "DU/1939/419"⟩, ⟨41, "DU/1949/297"⟩, ⟨67, "DU/1956/254"⟩, ⟨142, "DU/1959/170"⟩, ⟨159, "DU/1962/48"⟩, ⟨212, "DU/1962/49"⟩, ⟨234, "DU/1962/153"⟩, ⟨235, "DU/1963/116"⟩, ⟨246, "DU/1963/279"⟩, ⟨300, "DU/1970/137"⟩, ⟨320, "DU/1970/245"⟩, ⟨338, "DU/1974/157"⟩, ⟨418, "DU/1975/105"⟩, ⟨573, "DU/1982/52"⟩, ⟨600, "DU/1982/146"⟩, ⟨627, "DU/1982/267"⟩, ⟨826, "DU/1987/127"⟩, ⟨848, "DU/1989/158"⟩, ⟨1011, "DU/1990/88"⟩, ⟨1208, "DU/1991/28"⟩, ⟨1229, "DU/1991/178"⟩, ⟨1241, "DU/1991/272"⟩, ⟨1387, "DU/1991/408"⟩, ⟨1519, "DU/1962/48"⟩, ⟨1524, "DU/1994/1"⟩, ⟨1538, "DU/1994/2"⟩, ⟨1539, "DU/1994/96"⟩, ⟨1697, "DU/1994/415"⟩, ⟨1779, "DU/1990/506"⟩, ⟨1798, "DU/1995/17"⟩, ⟨1951, "DU/1995/420"⟩, ⟨1972, "DU/1995/474"⟩, ⟨1982, "DU/1995/446"⟩, ⟨2023, "DU/1995/724"⟩, ⟨2047, "DU/1996/113"⟩, ⟨2058, "DU/1996/410"⟩, ⟨2062, "DU/1996/495"⟩, ⟨2108, "DU/1997/117"⟩, ⟨2159, "DU/1997/468"⟩, ⟨2178, "DU/1997/369"⟩, ⟨2234, "DU/1997/739"⟩, ⟨2240, "DU/1997/590"⟩, ⟨2278, "DU/1997/592"⟩, ⟨2324, "DU/1997/591"⟩, ⟨2346, "DU/1997/774"⟩, ⟨2459, "DU/1997/680"⟩, ⟨2517, "DU/1997/780"⟩, ⟨2550, "DU/1997/942"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_668

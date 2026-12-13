import PlLaw.Ext

/-! DU/1997/943: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_943
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/108" => .uchylony
  | "DU/1952/182" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/163" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1972/298" => .uchylony
  | "DU/1974/115" => .uchylony
  | "DU/1974/282" => .uchylony
  | "DU/1980/18" => .obowiazujacy
  | "DU/1981/58" => .obowiazujacy
  | "DU/1982/112" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/34" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1987/175" => .uchylony
  | "DU/1987/178" => .uchylony
  | "DU/1987/202" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1989/407" => .uchylony
  | "DU/1989/408" => .uchylony
  | "DU/1989/433" => .uchylony
  | "DU/1989/434" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/172" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/199" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/194" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/472" => .uchylony
  | "DU/1991/492" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/74" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/18" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/428" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/205" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/344" => .uchylony
  | "DU/1993/416" => .uchylony
  | "DU/1993/50" => .uchylony
  | "DU/1993/583" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/473" => .obowiazujacy
  | "DU/1994/482" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/670" => .uchylony
  | "DU/1994/685" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/390" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/473" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/577" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/681" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/175" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/235" => .obowiazujacy
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/329" => .uchylony
  | "DU/1996/34" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/390" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/489" => .uchylony
  | "DU/1996/490" => .uchylony
  | "DU/1996/491" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/636" => .uchylony
  | "DU/1996/640" => .uchylony
  | "DU/1996/646" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/687" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/297" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/406" => .uchylony
  | "DU/1997/443" => .uchylony
  | "DU/1997/449" => .uchylony
  | "DU/1997/467" => .uchylony
  | "DU/1997/469" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/483" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/496" => .uchylony
  | "DU/1997/538" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/676" => .uchylony
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/721" => .uchylony
  | "DU/1997/722" => .uchylony
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/885" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1996/492"⟩, ⟨4, "DU/1996/775"⟩, ⟨124, "DU/1997/483"⟩, ⟨245, "DU/1989/192"⟩, ⟨250, "DU/1989/154"⟩, ⟨250, "DU/1990/198"⟩, ⟨250, "DU/1991/271"⟩, ⟨250, "DU/1997/805"⟩, ⟨250, "DU/1959/62"⟩, ⟨251, "DU/1992/78"⟩, ⟨251, "DU/1993/127"⟩, ⟨251, "DU/1995/426"⟩, ⟨251, "DU/1996/189"⟩, ⟨251, "DU/1996/680"⟩, ⟨251, "DU/1997/926"⟩, ⟨251, "DU/1966/151"⟩, ⟨252, "DU/1997/678"⟩, ⟨253, "DU/1980/18"⟩, ⟨253, "DU/1985/100"⟩, ⟨253, "DU/1990/60"⟩, ⟨253, "DU/1990/199"⟩, ⟨253, "DU/1996/350"⟩, ⟨256, "DU/1996/390"⟩, ⟨256, "DU/1981/58"⟩, ⟨257, "DU/1982/124"⟩, ⟨257, "DU/1982/187"⟩, ⟨257, "DU/1983/33"⟩, ⟨257, "DU/1990/206"⟩, ⟨257, "DU/1996/367"⟩, ⟨257, "DU/1997/471"⟩, ⟨258, "DU/1982/214"⟩, ⟨258, "DU/1984/187"⟩, ⟨258, "DU/1988/132"⟩, ⟨258, "DU/1989/178"⟩, ⟨258, "DU/1990/121"⟩, ⟨258, "DU/1991/234"⟩, ⟨258, "DU/1991/400"⟩, ⟨258, "DU/1991/425"⟩, ⟨258, "DU/1992/254"⟩, ⟨258, "DU/1992/451"⟩, ⟨258, "DU/1994/704"⟩, ⟨258, "DU/1995/640"⟩, ⟨258, "DU/1996/496"⟩, ⟨258, "DU/1997/604"⟩, ⟨259, "DU/1983/173"⟩, ⟨259, "DU/1989/178"⟩, ⟨259, "DU/1996/496"⟩, ⟨259, "DU/1996/775"⟩, ⟨259, "DU/1997/554"⟩, ⟨266, "DU/1991/464"⟩, ⟨266, "DU/1992/254"⟩, ⟨266, "DU/1994/3"⟩, ⟨266, "DU/1994/163"⟩, ⟨266, "DU/1997/272"⟩, ⟨266, "DU/1997/661"⟩, ⟨266, "DU/1997/769"⟩, ⟨271, "DU/1995/515"⟩, ⟨271, "DU/1996/496"⟩, ⟨271, "DU/1997/554"⟩, ⟨272, "DU/1989/154"⟩, ⟨272, "DU/1990/321"⟩, ⟨272, "DU/1991/425"⟩, ⟨272, "DU/1991/459"⟩, ⟨272, "DU/1993/34"⟩, ⟨272, "DU/1994/3"⟩, ⟨275, "DU/1990/179"⟩, ⟨275, "DU/1991/461"⟩, ⟨275, "DU/1992/254"⟩, ⟨275, "DU/1994/214"⟩, ⟨275, "DU/1995/515"⟩, ⟨275, "DU/1996/269"⟩, ⟨275, "DU/1996/496"⟩, ⟨275, "DU/1997/499"⟩, ⟨275, "DU/1997/554"⟩, ⟨275, "DU/1997/779"⟩, ⟨276, "DU/1991/461"⟩, ⟨276, "DU/1992/254"⟩, ⟨276, "DU/1994/214"⟩, ⟨276, "DU/1995/515"⟩, ⟨276, "DU/1996/269"⟩, ⟨276, "DU/1996/496"⟩, ⟨276, "DU/1996/775"⟩, ⟨276, "DU/1997/554"⟩, ⟨279, "DU/1992/254"⟩, ⟨279, "DU/1994/3"⟩, ⟨279, "DU/1994/163"⟩, ⟨279, "DU/1994/591"⟩, ⟨279, "DU/1996/110"⟩, ⟨279, "DU/1997/661"⟩, ⟨279, "DU/1997/770"⟩, ⟨280, "DU/1994/591"⟩, ⟨280, "DU/1995/601"⟩, ⟨280, "DU/1995/640"⟩, ⟨280, "DU/1996/496"⟩, ⟨280, "DU/1996/621"⟩, ⟨280, "DU/1997/348"⟩, ⟨280, "DU/1997/484"⟩, ⟨280, "DU/1997/770"⟩, ⟨280, "DU/1997/775"⟩, ⟨280, "DU/1997/926"⟩, ⟨287, "DU/1991/75"⟩, ⟨287, "DU/1992/85"⟩, ⟨287, "DU/1993/133"⟩, ⟨287, "DU/1993/602"⟩, ⟨287, "DU/1993/645"⟩, ⟨287, "DU/1994/482"⟩, ⟨287, "DU/1995/681"⟩, ⟨287, "DU/1997/83"⟩, ⟨287, "DU/1997/405"⟩, ⟨287, "DU/1997/436"⟩, ⟨292, "DU/1991/350"⟩, ⟨292, "DU/1992/85"⟩, ⟨292, "DU/1993/127"⟩, ⟨292, "DU/1995/25"⟩, ⟨292, "DU/1996/461"⟩, ⟨297, "DU/1996/496"⟩, ⟨297, "DU/1991/425"⟩, ⟨313, "DU/1991/335"⟩, ⟨313, "DU/1996/496"⟩, ⟨313, "DU/1997/770"⟩, ⟨314, "DU/1993/646"⟩, ⟨314, "DU/1994/163"⟩, ⟨314, "DU/1994/419"⟩, ⟨314, "DU/1994/547"⟩, ⟨314, "DU/1994/626"⟩, ⟨314, "DU/1995/25"⟩, ⟨314, "DU/1995/654"⟩, ⟨314, "DU/1996/395"⟩, ⟨314, "DU/1996/638"⟩, ⟨314, "DU/1996/686"⟩, ⟨314, "DU/1996/776"⟩, ⟨314, "DU/1997/164"⟩, ⟨314, "DU/1997/770"⟩, ⟨314, "DU/1997/776"⟩, ⟨314, "DU/1997/926"⟩, ⟨314, "DU/1997/934"⟩, ⟨314, "DU/1991/350"⟩, ⟨317, "DU/1992/84"⟩, ⟨317, "DU/1993/602"⟩, ⟨317, "DU/1994/385"⟩, ⟨317, "DU/1995/473"⟩, ⟨317, "DU/1995/681"⟩, ⟨317, "DU/1996/395"⟩, ⟨317, "DU/1996/461"⟩, ⟨317, "DU/1997/164"⟩, ⟨317, "DU/1997/725"⟩, ⟨320, "DU/1991/493"⟩, ⟨321, "DU/1992/428"⟩, ⟨321, "DU/1995/601"⟩, ⟨321, "DU/1996/262"⟩, ⟨321, "DU/1996/496"⟩, ⟨321, "DU/1997/255"⟩, ⟨321, "DU/1997/679"⟩, ⟨321, "DU/1997/734"⟩, ⟨322, "DU/1993/78"⟩, ⟨322, "DU/1995/334"⟩, ⟨322, "DU/1996/646"⟩, ⟨323, "DU/1993/127"⟩, ⟨323, "DU/1995/702"⟩, ⟨323, "DU/1997/776"⟩, ⟨323, "DU/1997/926"⟩, ⟨324, "DU/1993/82"⟩, ⟨324, "DU/1996/235"⟩, ⟨324, "DU/1996/496"⟩, ⟨324, "DU/1996/561"⟩, ⟨324, "DU/1997/603"⟩, ⟨325, "DU/1995/640"⟩, ⟨325, "DU/1997/554"⟩, ⟨325, "DU/1997/604"⟩, ⟨325, "DU/1997/770"⟩, ⟨326, "DU/1994/473"⟩, ⟨326, "DU/1997/255"⟩, ⟨326, "DU/1997/484"⟩, ⟨329, "DU/1996/496"⟩, ⟨329, "DU/1997/726"⟩, ⟨332, "DU/1995/654"⟩, ⟨332, "DU/1996/496"⟩, ⟨332, "DU/1996/775"⟩, ⟨332, "DU/1997/507"⟩, ⟨332, "DU/1997/651"⟩, ⟨332, "DU/1997/741"⟩, ⟨332, "DU/1997/939"⟩, ⟨335, "DU/1997/770"⟩, ⟨339, "DU/1996/491"⟩, ⟨343, "DU/1996/492"⟩, ⟨343, "DU/1996/775"⟩, ⟨344, "DU/1996/775"⟩, ⟨344, "DU/1997/673"⟩, ⟨344, "DU/1997/741"⟩, ⟨460, "DU/1991/425"⟩, ⟨460, "DU/1996/496"⟩, ⟨462, "DU/1995/310"⟩, ⟨463, "DU/1991/444"⟩, ⟨464, "DU/1991/24"⟩, ⟨464, "DU/1997/770"⟩, ⟨466, "DU/1996/56"⟩, ⟨466, "DU/1996/474"⟩, ⟨466, "DU/1997/770"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨245, "DU/1952/182"⟩, ⟨245, "DU/1960/163"⟩, ⟨245, "DU/1988/324"⟩, ⟨245, "DU/1950/108"⟩, ⟨250, "DU/1972/298"⟩, ⟨251, "DU/1991/161"⟩, ⟨252, "DU/1992/18"⟩, ⟨252, "DU/1995/17"⟩, ⟨252, "DU/1995/163"⟩, ⟨252, "DU/1996/44"⟩, ⟨252, "DU/1996/647"⟩, ⟨252, "DU/1997/496"⟩, ⟨252, "DU/1974/282"⟩, ⟨257, "DU/1986/202"⟩, ⟨257, "DU/1995/17"⟩, ⟨257, "DU/1997/153"⟩, ⟨258, "DU/1989/24"⟩, ⟨258, "DU/1996/402"⟩, ⟨258, "DU/1997/882"⟩, ⟨266, "DU/1991/194"⟩, ⟨266, "DU/1996/175"⟩, ⟨266, "DU/1996/402"⟩, ⟨266, "DU/1997/467"⟩, ⟨266, "DU/1985/170"⟩, ⟨271, "DU/1987/202"⟩, ⟨271, "DU/1997/406"⟩, ⟨272, "DU/1990/297"⟩, ⟨272, "DU/1990/504"⟩, ⟨272, "DU/1997/153"⟩, ⟨272, "DU/1997/590"⟩, ⟨275, "DU/1991/422"⟩, ⟨275, "DU/1995/17"⟩, ⟨275, "DU/1995/163"⟩, ⟨275, "DU/1997/153"⟩, ⟨275, "DU/1997/680"⟩, ⟨276, "DU/1990/180"⟩, ⟨276, "DU/1991/422"⟩, ⟨276, "DU/1995/17"⟩, ⟨276, "DU/1995/163"⟩, ⟨276, "DU/1997/153"⟩, ⟨276, "DU/1997/443"⟩, ⟨279, "DU/1990/385"⟩, ⟨279, "DU/1992/314"⟩, ⟨279, "DU/1994/509"⟩, ⟨279, "DU/1996/34"⟩, ⟨279, "DU/1997/153"⟩, ⟨279, "DU/1997/590"⟩, ⟨280, "DU/1993/344"⟩, ⟨280, "DU/1994/344"⟩, ⟨280, "DU/1994/685"⟩, ⟨280, "DU/1995/390"⟩, ⟨280, "DU/1996/402"⟩, ⟨280, "DU/1996/647"⟩, ⟨280, "DU/1997/883"⟩, ⟨280, "DU/1991/18"⟩, ⟨287, "DU/1991/450"⟩, ⟨287, "DU/1995/17"⟩, ⟨287, "DU/1997/153"⟩, ⟨291, "DU/1991/74"⟩, ⟨292, "DU/1991/201"⟩, ⟨292, "DU/1991/472"⟩, ⟨292, "DU/1993/50"⟩, ⟨292, "DU/1995/1"⟩, ⟨292, "DU/1995/577"⟩, ⟨297, "DU/1996/329"⟩, ⟨297, "DU/1997/153"⟩, ⟨313, "DU/1997/885"⟩, ⟨314, "DU/1993/416"⟩, ⟨314, "DU/1994/602"⟩, ⟨314, "DU/1996/113"⟩, ⟨314, "DU/1997/153"⟩, ⟨314, "DU/1997/449"⟩, ⟨314, "DU/1997/538"⟩, ⟨314, "DU/1997/592"⟩, ⟨314, "DU/1997/932"⟩, ⟨314, "DU/1997/933"⟩, ⟨317, "DU/1991/450"⟩, ⟨317, "DU/1993/583"⟩, ⟨317, "DU/1995/17"⟩, ⟨317, "DU/1996/636"⟩, ⟨317, "DU/1996/687"⟩, ⟨317, "DU/1997/676"⟩, ⟨320, "DU/1997/721"⟩, ⟨321, "DU/1994/344"⟩, ⟨321, "DU/1997/153"⟩, ⟨323, "DU/1993/50"⟩, ⟨323, "DU/1993/599"⟩, ⟨323, "DU/1994/670"⟩, ⟨323, "DU/1995/231"⟩, ⟨323, "DU/1996/640"⟩, ⟨323, "DU/1997/722"⟩, ⟨325, "DU/1993/205"⟩, ⟨325, "DU/1997/297"⟩, ⟨325, "DU/1997/443"⟩, ⟨326, "DU/1994/2"⟩, ⟨326, "DU/1994/369"⟩, ⟨329, "DU/1994/415"⟩, ⟨329, "DU/1997/885"⟩, ⟨335, "DU/1996/489"⟩, ⟨339, "DU/1997/443"⟩, ⟨344, "DU/1996/493"⟩, ⟨354, "DU/1997/469"⟩, ⟨457, "DU/1974/115"⟩, ⟨457, "DU/1984/34"⟩, ⟨458, "DU/1982/112"⟩, ⟨459, "DU/1987/175"⟩, ⟨459, "DU/1990/172"⟩, ⟨460, "DU/1987/178"⟩, ⟨460, "DU/1990/385"⟩, ⟨461, "DU/1989/407"⟩, ⟨462, "DU/1989/408"⟩, ⟨462, "DU/1990/504"⟩, ⟨463, "DU/1989/433"⟩, ⟨463, "DU/1991/492"⟩, ⟨464, "DU/1989/434"⟩, ⟨465, "DU/1996/490"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_943

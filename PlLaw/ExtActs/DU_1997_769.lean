import PlLaw.Ext

/-! DU/1997/769: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_769
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/502" => .uchylony
  | "DU/1934/503" => .uchylony
  | "DU/1945/224" => .uchylony
  | "DU/1946/197" => .uchylony
  | "DU/1946/321" => .uchylony
  | "DU/1946/329" => .uchylony
  | "DU/1947/20" => .obowiazujacy
  | "DU/1950/312" => .uchylony
  | "DU/1961/319" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1969/95" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/146" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/217" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1984/97" => .obowiazujacy
  | "DU/1985/137" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1988/326" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/106" => .obowiazujacy
  | "DU/1989/148" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/194" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/442" => .uchylony
  | "DU/1989/92" => .obowiazujacy
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1990/464" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/506" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1990/98" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/194" => .uchylony
  | "DU/1991/203" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/321" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/418" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/492" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/80" => .uchylony
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/315" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/355" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1995/700" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/148" => .obowiazujacy
  | "DU/1996/175" => .uchylony
  | "DU/1996/177" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/199" => .uchylony
  | "DU/1996/2" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/467" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/518" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/589" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/677" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/723" => .obowiazujacy
  | "DU/1997/733" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/1964/296"⟩, ⟨36, "DU/1964/296"⟩, ⟨59, "DU/1964/296"⟩, ⟨72, "DU/1964/296"⟩, ⟨208, "DU/1964/296"⟩, ⟨214, "DU/1964/296"⟩, ⟨223, "DU/1964/94"⟩, ⟨223, "DU/1994/591"⟩, ⟨223, "DU/1995/478"⟩, ⟨223, "DU/1997/554"⟩, ⟨256, "DU/1947/20"⟩, ⟨256, "DU/1964/94"⟩, ⟨257, "DU/1964/296"⟩, ⟨257, "DU/1965/113"⟩, ⟨257, "DU/1975/234"⟩, ⟨257, "DU/1982/82"⟩, ⟨257, "DU/1982/210"⟩, ⟨257, "DU/1983/33"⟩, ⟨257, "DU/1985/86"⟩, ⟨257, "DU/1987/123"⟩, ⟨257, "DU/1990/198"⟩, ⟨257, "DU/1990/306"⟩, ⟨257, "DU/1990/318"⟩, ⟨257, "DU/1991/24"⟩, ⟨257, "DU/1991/92"⟩, ⟨257, "DU/1991/496"⟩, ⟨257, "DU/1993/53"⟩, ⟨257, "DU/1995/417"⟩, ⟨257, "DU/1996/110"⟩, ⟨257, "DU/1996/189"⟩, ⟨257, "DU/1996/350"⟩, ⟨257, "DU/1996/703"⟩, ⟨257, "DU/1997/270"⟩, ⟨257, "DU/1997/348"⟩, ⟨257, "DU/1997/471"⟩, ⟨257, "DU/1997/752"⟩, ⟨262, "DU/1991/329"⟩, ⟨262, "DU/1991/444"⟩, ⟨262, "DU/1991/464"⟩, ⟨262, "DU/1993/82"⟩, ⟨262, "DU/1993/280"⟩, ⟨262, "DU/1994/3"⟩, ⟨262, "DU/1994/547"⟩, ⟨262, "DU/1995/791"⟩, ⟨262, "DU/1996/496"⟩, ⟨262, "DU/1996/561"⟩, ⟨262, "DU/1996/775"⟩, ⟨262, "DU/1997/272"⟩, ⟨262, "DU/1981/122"⟩, ⟨269, "DU/1994/591"⟩, ⟨270, "DU/1995/654"⟩, ⟨270, "DU/1996/32"⟩, ⟨270, "DU/1996/110"⟩, ⟨270, "DU/1997/183"⟩, ⟨270, "DU/1997/723"⟩, ⟨270, "DU/1982/210"⟩, ⟨281, "DU/1982/217"⟩, ⟨284, "DU/1984/97"⟩, ⟨289, "DU/1996/367"⟩, ⟨289, "DU/1997/471"⟩, ⟨289, "DU/1997/604"⟩, ⟨289, "DU/1997/679"⟩, ⟨289, "DU/1997/752"⟩, ⟨290, "DU/1991/464"⟩, ⟨290, "DU/1992/254"⟩, ⟨290, "DU/1994/3"⟩, ⟨290, "DU/1994/163"⟩, ⟨290, "DU/1997/272"⟩, ⟨290, "DU/1997/661"⟩, ⟨297, "DU/1990/198"⟩, ⟨297, "DU/1991/179"⟩, ⟨297, "DU/1993/127"⟩, ⟨297, "DU/1993/212"⟩, ⟨297, "DU/1993/646"⟩, ⟨297, "DU/1994/627"⟩, ⟨297, "DU/1995/310"⟩, ⟨297, "DU/1995/426"⟩, ⟨297, "DU/1995/700"⟩, ⟨297, "DU/1995/713"⟩, ⟨297, "DU/1997/44"⟩, ⟨297, "DU/1997/272"⟩, ⟨297, "DU/1997/348"⟩, ⟨297, "DU/1997/471"⟩, ⟨297, "DU/1997/554"⟩, ⟨297, "DU/1997/602"⟩, ⟨297, "DU/1997/733"⟩, ⟨297, "DU/1997/740"⟩, ⟨308, "DU/1989/92"⟩, ⟨309, "DU/1989/104"⟩, ⟨309, "DU/1990/86"⟩, ⟨309, "DU/1996/118"⟩, ⟨320, "DU/1989/106"⟩, ⟨320, "DU/1989/115"⟩, ⟨324, "DU/1989/229"⟩, ⟨325, "DU/1989/194"⟩, ⟨326, "DU/1989/195"⟩, ⟨326, "DU/1992/368"⟩, ⟨326, "DU/1996/189"⟩, ⟨331, "DU/1990/198"⟩, ⟨331, "DU/1990/253"⟩, ⟨331, "DU/1991/425"⟩, ⟨331, "DU/1991/464"⟩, ⟨331, "DU/1996/542"⟩, ⟨332, "DU/1997/272"⟩, ⟨332, "DU/1997/554"⟩, ⟨338, "DU/1991/234"⟩, ⟨338, "DU/1994/163"⟩, ⟨338, "DU/1996/110"⟩, ⟨338, "DU/1996/355"⟩, ⟨338, "DU/1996/723"⟩, ⟨338, "DU/1997/518"⟩, ⟨338, "DU/1997/554"⟩, ⟨338, "DU/1997/589"⟩, ⟨346, "DU/1991/235"⟩, ⟨346, "DU/1996/148"⟩, ⟨359, "DU/1994/591"⟩, ⟨359, "DU/1996/110"⟩, ⟨359, "DU/1997/661"⟩, ⟨362, "DU/1995/439"⟩, ⟨362, "DU/1996/775"⟩, ⟨362, "DU/1997/554"⟩, ⟨382, "DU/1996/639"⟩, ⟨390, "DU/1996/703"⟩, ⟨408, "DU/1996/703"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨223, "DU/1934/502"⟩, ⟨223, "DU/1946/321"⟩, ⟨223, "DU/1950/312"⟩, ⟨223, "DU/1969/95"⟩, ⟨223, "DU/1988/326"⟩, ⟨223, "DU/1990/98"⟩, ⟨223, "DU/1990/298"⟩, ⟨223, "DU/1991/155"⟩, ⟨223, "DU/1991/418"⟩, ⟨223, "DU/1991/480"⟩, ⟨223, "DU/1996/43"⟩, ⟨256, "DU/1934/503"⟩, ⟨256, "DU/1945/224"⟩, ⟨256, "DU/1946/197"⟩, ⟨256, "DU/1946/329"⟩, ⟨256, "DU/1961/319"⟩, ⟨257, "DU/1974/157"⟩, ⟨257, "DU/1974/231"⟩, ⟨257, "DU/1984/241"⟩, ⟨257, "DU/1988/324"⟩, ⟨257, "DU/1989/21"⟩, ⟨257, "DU/1989/175"⟩, ⟨257, "DU/1990/88"⟩, ⟨257, "DU/1990/464"⟩, ⟨257, "DU/1994/509"⟩, ⟨257, "DU/1997/643"⟩, ⟨262, "DU/1991/80"⟩, ⟨262, "DU/1994/368"⟩, ⟨262, "DU/1995/2"⟩, ⟨262, "DU/1995/474"⟩, ⟨262, "DU/1996/405"⟩, ⟨262, "DU/1997/675"⟩, ⟨269, "DU/1989/148"⟩, ⟨269, "DU/1989/442"⟩, ⟨269, "DU/1991/253"⟩, ⟨269, "DU/1991/480"⟩, ⟨269, "DU/1982/146"⟩, ⟨270, "DU/1995/288"⟩, ⟨284, "DU/1991/203"⟩, ⟨289, "DU/1994/25"⟩, ⟨289, "DU/1994/355"⟩, ⟨289, "DU/1994/421"⟩, ⟨289, "DU/1994/509"⟩, ⟨289, "DU/1995/163"⟩, ⟨289, "DU/1995/406"⟩, ⟨289, "DU/1997/751"⟩, ⟨289, "DU/1985/137"⟩, ⟨290, "DU/1991/194"⟩, ⟨290, "DU/1996/175"⟩, ⟨290, "DU/1996/402"⟩, ⟨290, "DU/1997/467"⟩, ⟨290, "DU/1985/170"⟩, ⟨297, "DU/1988/324"⟩, ⟨297, "DU/1990/149"⟩, ⟨297, "DU/1990/504"⟩, ⟨297, "DU/1991/128"⟩, ⟨297, "DU/1991/321"⟩, ⟨297, "DU/1991/452"⟩, ⟨297, "DU/1991/457"⟩, ⟨297, "DU/1991/460"⟩, ⟨297, "DU/1994/96"⟩, ⟨297, "DU/1995/446"⟩, ⟨297, "DU/1996/177"⟩, ⟨297, "DU/1996/199"⟩, ⟨297, "DU/1997/117"⟩, ⟨297, "DU/1997/369"⟩, ⟨297, "DU/1997/591"⟩, ⟨297, "DU/1997/677"⟩, ⟨324, "DU/1989/175"⟩, ⟨324, "DU/1990/88"⟩, ⟨331, "DU/1990/506"⟩, ⟨331, "DU/1991/492"⟩, ⟨331, "DU/1995/446"⟩, ⟨332, "DU/1996/62"⟩, ⟨332, "DU/1997/685"⟩, ⟨332, "DU/1990/344"⟩, ⟨338, "DU/1996/2"⟩, ⟨338, "DU/1996/283"⟩, ⟨359, "DU/1991/408"⟩, ⟨359, "DU/1992/315"⟩, ⟨359, "DU/1995/682"⟩, ⟨382, "DU/1996/113"⟩, ⟨382, "DU/1997/680"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_769

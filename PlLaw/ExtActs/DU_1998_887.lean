import PlLaw.Ext

/-! DU/1998/887: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_887
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/87" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1969/95" => .uchylony
  | "DU/1973/225" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/232" => .uchylony
  | "DU/1975/94" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/145" => .uchylony
  | "DU/1983/99" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1986/202" => .uchylony
  | "DU/1989/137" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/250" => .uchylony
  | "DU/1989/441" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/474" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/344" => .uchylony
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/288" => .uchylony
  | "DU/1995/333" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/435" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/564" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/617" => .uchylony
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/43" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/1042" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/128" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/675" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/692" => .obowiazujacy
  | "DU/1997/723" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/431" => .obowiazujacy
  | "DU/1998/610" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/684" => .uchylony
  | "DU/1998/685" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨97, "DU/1995/654"⟩, ⟨97, "DU/1996/32"⟩, ⟨97, "DU/1996/110"⟩, ⟨97, "DU/1997/183"⟩, ⟨97, "DU/1997/723"⟩, ⟨97, "DU/1997/769"⟩, ⟨97, "DU/1982/210"⟩, ⟨190, "DU/1997/776"⟩, ⟨190, "DU/1997/1082"⟩, ⟨190, "DU/1998/628"⟩, ⟨190, "DU/1998/668"⟩, ⟨241, "DU/1997/926"⟩, ⟨241, "DU/1997/1083"⟩, ⟨241, "DU/1998/668"⟩, ⟨270, "DU/1995/426"⟩, ⟨270, "DU/1996/189"⟩, ⟨270, "DU/1996/496"⟩, ⟨270, "DU/1996/703"⟩, ⟨270, "DU/1997/349"⟩, ⟨270, "DU/1997/770"⟩, ⟨270, "DU/1997/940"⟩, ⟨270, "DU/1998/756"⟩, ⟨363, "DU/1998/610"⟩, ⟨367, "DU/1974/141"⟩, ⟨406, "DU/1998/756"⟩, ⟨416, "DU/1994/591"⟩, ⟨416, "DU/1995/601"⟩, ⟨416, "DU/1995/640"⟩, ⟨416, "DU/1996/496"⟩, ⟨416, "DU/1996/621"⟩, ⟨416, "DU/1997/348"⟩, ⟨416, "DU/1997/484"⟩, ⟨416, "DU/1997/770"⟩, ⟨416, "DU/1997/775"⟩, ⟨416, "DU/1997/926"⟩, ⟨416, "DU/1997/943"⟩, ⟨416, "DU/1997/1042"⟩, ⟨611, "DU/1974/141"⟩, ⟨702, "DU/1964/296"⟩, ⟨819, "DU/1950/87"⟩, ⟨819, "DU/1950/111"⟩, ⟨822, "DU/1996/496"⟩, ⟨822, "DU/1997/272"⟩, ⟨822, "DU/1997/554"⟩, ⟨822, "DU/1997/770"⟩, ⟨822, "DU/1997/926"⟩, ⟨823, "DU/1993/646"⟩, ⟨823, "DU/1994/163"⟩, ⟨823, "DU/1994/419"⟩, ⟨823, "DU/1994/547"⟩, ⟨823, "DU/1994/626"⟩, ⟨823, "DU/1995/25"⟩, ⟨823, "DU/1995/654"⟩, ⟨823, "DU/1996/395"⟩, ⟨823, "DU/1996/638"⟩, ⟨823, "DU/1996/686"⟩, ⟨823, "DU/1996/776"⟩, ⟨823, "DU/1997/164"⟩, ⟨823, "DU/1997/770"⟩, ⟨823, "DU/1997/776"⟩, ⟨823, "DU/1997/926"⟩, ⟨823, "DU/1997/943"⟩, ⟨823, "DU/1998/430"⟩, ⟨823, "DU/1998/471"⟩, ⟨823, "DU/1998/756"⟩, ⟨823, "DU/1991/350"⟩, ⟨830, "DU/1993/646"⟩, ⟨830, "DU/1994/163"⟩, ⟨830, "DU/1994/406"⟩, ⟨830, "DU/1994/419"⟩, ⟨830, "DU/1994/547"⟩, ⟨830, "DU/1994/627"⟩, ⟨830, "DU/1995/25"⟩, ⟨830, "DU/1995/433"⟩, ⟨830, "DU/1995/478"⟩, ⟨830, "DU/1995/654"⟩, ⟨830, "DU/1995/704"⟩, ⟨830, "DU/1996/639"⟩, ⟨830, "DU/1996/686"⟩, ⟨830, "DU/1997/44"⟩, ⟨830, "DU/1997/484"⟩, ⟨830, "DU/1997/770"⟩, ⟨830, "DU/1997/776"⟩, ⟨830, "DU/1997/926"⟩, ⟨830, "DU/1997/939"⟩, ⟨830, "DU/1998/383"⟩, ⟨830, "DU/1998/756"⟩, ⟨830, "DU/1992/86"⟩, ⟨831, "DU/1997/776"⟩, ⟨831, "DU/1998/668"⟩, ⟨843, "DU/1997/255"⟩, ⟨843, "DU/1997/403"⟩, ⟨843, "DU/1997/569"⟩, ⟨843, "DU/1997/692"⟩, ⟨843, "DU/1997/770"⟩, ⟨843, "DU/1997/776"⟩, ⟨843, "DU/1998/431"⟩, ⟨843, "DU/1998/668"⟩, ⟨853, "DU/1998/887"⟩, ⟨856, "DU/1998/756"⟩, ⟨868, "DU/1997/776"⟩, ⟨868, "DU/1997/1082"⟩, ⟨868, "DU/1998/628"⟩, ⟨868, "DU/1998/668"⟩, ⟨910, "DU/1985/85"⟩, ⟨910, "DU/1990/206"⟩, ⟨910, "DU/1997/272"⟩, ⟨910, "DU/1998/431"⟩, ⟨920, "DU/1990/206"⟩, ⟨920, "DU/1991/24"⟩, ⟨920, "DU/1991/474"⟩, ⟨920, "DU/1994/385"⟩, ⟨920, "DU/1995/426"⟩, ⟨920, "DU/1997/770"⟩, ⟨920, "DU/1998/668"⟩, ⟨921, "DU/1989/190"⟩, ⟨921, "DU/1990/206"⟩, ⟨921, "DU/1996/461"⟩, ⟨922, "DU/1996/461"⟩, ⟨923, "DU/1990/206"⟩, ⟨923, "DU/1991/474"⟩, ⟨923, "DU/1996/461"⟩, ⟨923, "DU/1996/585"⟩, ⟨923, "DU/1998/668"⟩, ⟨924, "DU/1985/85"⟩, ⟨924, "DU/1990/206"⟩, ⟨924, "DU/1997/272"⟩, ⟨924, "DU/1998/431"⟩, ⟨925, "DU/1990/206"⟩, ⟨925, "DU/1996/461"⟩, ⟨930, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨97, "DU/1995/288"⟩, ⟨270, "DU/1991/512"⟩, ⟨270, "DU/1994/1"⟩, ⟨270, "DU/1996/43"⟩, ⟨270, "DU/1997/153"⟩, ⟨270, "DU/1997/751"⟩, ⟨363, "DU/1997/932"⟩, ⟨406, "DU/1997/153"⟩, ⟨406, "DU/1997/468"⟩, ⟨416, "DU/1993/344"⟩, ⟨416, "DU/1994/344"⟩, ⟨416, "DU/1994/685"⟩, ⟨416, "DU/1995/390"⟩, ⟨416, "DU/1996/402"⟩, ⟨416, "DU/1996/647"⟩, ⟨416, "DU/1997/883"⟩, ⟨416, "DU/1991/18"⟩, ⟨819, "DU/1969/95"⟩, ⟨819, "DU/1975/94"⟩, ⟨822, "DU/1995/564"⟩, ⟨822, "DU/1997/675"⟩, ⟨822, "DU/1990/504"⟩, ⟨823, "DU/1993/416"⟩, ⟨823, "DU/1994/602"⟩, ⟨823, "DU/1996/113"⟩, ⟨823, "DU/1997/153"⟩, ⟨823, "DU/1997/449"⟩, ⟨823, "DU/1997/538"⟩, ⟨823, "DU/1997/592"⟩, ⟨823, "DU/1997/932"⟩, ⟨823, "DU/1997/933"⟩, ⟨823, "DU/1998/685"⟩, ⟨830, "DU/1993/482"⟩, ⟨830, "DU/1994/2"⟩, ⟨830, "DU/1994/368"⟩, ⟨830, "DU/1994/602"⟩, ⟨830, "DU/1996/113"⟩, ⟨830, "DU/1996/146"⟩, ⟨830, "DU/1996/405"⟩, ⟨830, "DU/1997/153"⟩, ⟨830, "DU/1997/592"⟩, ⟨830, "DU/1997/685"⟩, ⟨830, "DU/1997/754"⟩, ⟨830, "DU/1997/932"⟩, ⟨830, "DU/1997/933"⟩, ⟨830, "DU/1997/945"⟩, ⟨830, "DU/1998/685"⟩, ⟨831, "DU/1994/1"⟩, ⟨831, "DU/1995/435"⟩, ⟨831, "DU/1996/34"⟩, ⟨831, "DU/1997/153"⟩, ⟨843, "DU/1997/128"⟩, ⟨843, "DU/1997/153"⟩, ⟨843, "DU/1998/684"⟩, ⟨843, "DU/1995/1"⟩, ⟨856, "DU/1997/153"⟩, ⟨856, "DU/1997/468"⟩, ⟨910, "DU/1983/99"⟩, ⟨920, "DU/1989/137"⟩, ⟨920, "DU/1989/441"⟩, ⟨920, "DU/1991/450"⟩, ⟨920, "DU/1995/17"⟩, ⟨920, "DU/1998/684"⟩, ⟨920, "DU/1986/202"⟩, ⟨921, "DU/1983/145"⟩, ⟨921, "DU/1986/202"⟩, ⟨921, "DU/1995/17"⟩, ⟨921, "DU/1997/153"⟩, ⟨921, "DU/1973/225"⟩, ⟨922, "DU/1995/333"⟩, ⟨922, "DU/1995/617"⟩, ⟨922, "DU/1997/153"⟩, ⟨922, "DU/1975/232"⟩, ⟨923, "DU/1989/250"⟩, ⟨923, "DU/1991/450"⟩, ⟨923, "DU/1995/17"⟩, ⟨923, "DU/1997/153"⟩, ⟨923, "DU/1976/235"⟩, ⟨924, "DU/1983/99"⟩, ⟨925, "DU/1989/156"⟩, ⟨925, "DU/1991/450"⟩, ⟨925, "DU/1995/17"⟩, ⟨925, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_887

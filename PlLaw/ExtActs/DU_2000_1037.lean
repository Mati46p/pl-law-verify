import PlLaw.Ext

/-! DU/2000/1037: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1037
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
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1986/202" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1988/326" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1990/98" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/418" => .uchylony
  | "DU/1991/480" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/592" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1996/43" => .uchylony
  | "DU/1996/475" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/729" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/551" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/992" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1964/93"⟩, ⟨116, "DU/1964/93"⟩, ⟨887, "DU/1964/296"⟩, ⟨1304, "DU/1947/20"⟩, ⟨1598, "DU/1964/296"⟩, ⟨2344, "DU/1995/426"⟩, ⟨2344, "DU/1996/189"⟩, ⟨2344, "DU/1996/496"⟩, ⟨2344, "DU/1996/703"⟩, ⟨2344, "DU/1997/349"⟩, ⟨2344, "DU/1997/770"⟩, ⟨2344, "DU/1997/940"⟩, ⟨2344, "DU/1998/756"⟩, ⟨2344, "DU/2000/306"⟩, ⟨2344, "DU/2000/948"⟩, ⟨2349, "DU/1964/296"⟩, ⟨2349, "DU/1965/113"⟩, ⟨2349, "DU/1975/234"⟩, ⟨2349, "DU/1982/82"⟩, ⟨2349, "DU/1982/210"⟩, ⟨2349, "DU/1983/33"⟩, ⟨2349, "DU/1985/86"⟩, ⟨2349, "DU/1987/123"⟩, ⟨2349, "DU/1990/198"⟩, ⟨2349, "DU/1990/306"⟩, ⟨2349, "DU/1990/318"⟩, ⟨2349, "DU/1991/24"⟩, ⟨2349, "DU/1991/92"⟩, ⟨2349, "DU/1991/496"⟩, ⟨2349, "DU/1993/53"⟩, ⟨2349, "DU/1995/417"⟩, ⟨2349, "DU/1996/110"⟩, ⟨2349, "DU/1996/189"⟩, ⟨2349, "DU/1996/350"⟩, ⟨2349, "DU/1996/703"⟩, ⟨2349, "DU/1997/270"⟩, ⟨2349, "DU/1997/348"⟩, ⟨2349, "DU/1997/471"⟩, ⟨2349, "DU/1997/752"⟩, ⟨2349, "DU/1997/769"⟩, ⟨2349, "DU/1997/934"⟩, ⟨2349, "DU/1997/940"⟩, ⟨2349, "DU/1998/668"⟩, ⟨2349, "DU/1998/757"⟩, ⟨2349, "DU/1999/532"⟩, ⟨2349, "DU/2000/269"⟩, ⟨2349, "DU/2000/552"⟩, ⟨2349, "DU/2000/665"⟩, ⟨2352, "DU/1982/124"⟩, ⟨2352, "DU/1982/187"⟩, ⟨2352, "DU/1983/33"⟩, ⟨2352, "DU/1990/206"⟩, ⟨2352, "DU/1996/367"⟩, ⟨2352, "DU/1997/471"⟩, ⟨2352, "DU/1997/943"⟩, ⟨2352, "DU/1998/668"⟩, ⟨2352, "DU/1999/853"⟩, ⟨2352, "DU/2000/439"⟩, ⟨2355, "DU/1982/145"⟩, ⟨2355, "DU/1996/496"⟩, ⟨2355, "DU/1997/471"⟩, ⟨2355, "DU/1998/668"⟩, ⟨2355, "DU/1999/853"⟩, ⟨2355, "DU/1999/931"⟩, ⟨2355, "DU/2000/545"⟩, ⟨2356, "DU/1991/91"⟩, ⟨2356, "DU/2000/551"⟩, ⟨2357, "DU/1994/591"⟩, ⟨2357, "DU/1997/183"⟩, ⟨2357, "DU/1997/272"⟩, ⟨2357, "DU/1997/554"⟩, ⟨2357, "DU/1997/939"⟩, ⟨2357, "DU/1998/382"⟩, ⟨2357, "DU/1998/668"⟩, ⟨2357, "DU/1998/669"⟩, ⟨2357, "DU/1999/75"⟩, ⟨2357, "DU/1999/931"⟩, ⟨2357, "DU/2000/703"⟩, ⟨2358, "DU/1996/475"⟩, ⟨2361, "DU/1995/574"⟩, ⟨2361, "DU/1997/554"⟩, ⟨2361, "DU/1998/668"⟩, ⟨2361, "DU/2000/702"⟩, ⟨2364, "DU/1998/668"⟩, ⟨2364, "DU/1998/1115"⟩, ⟨2364, "DU/2000/136"⟩, ⟨2365, "DU/1996/475"⟩, ⟨2365, "DU/1997/554"⟩, ⟨2366, "DU/1997/152"⟩, ⟨2366, "DU/1997/554"⟩, ⟨2366, "DU/1998/668"⟩, ⟨2366, "DU/1998/1115"⟩, ⟨2366, "DU/1999/636"⟩, ⟨2366, "DU/1999/729"⟩, ⟨2366, "DU/2000/136"⟩, ⟨2366, "DU/2000/698"⟩, ⟨2367, "DU/1998/669"⟩, ⟨2367, "DU/1998/715"⟩, ⟨2367, "DU/2000/702"⟩, ⟨2368, "DU/2000/1037"⟩, ⟨2369, "DU/2000/1037"⟩, ⟨2370, "DU/2000/1037"⟩, ⟨2371, "DU/2000/1037"⟩, ⟨2372, "DU/2000/1037"⟩, ⟨2373, "DU/2000/1037"⟩, ⟨2374, "DU/1997/926"⟩, ⟨2374, "DU/1997/1083"⟩, ⟨2374, "DU/1998/668"⟩, ⟨2374, "DU/1999/1062"⟩, ⟨2379, "DU/1997/939"⟩, ⟨2379, "DU/1998/1118"⟩, ⟨2379, "DU/1999/399"⟩, ⟨2379, "DU/2000/1027"⟩, ⟨2380, "DU/2000/1037"⟩, ⟨2382, "DU/2000/1037"⟩, ⟨2383, "DU/2000/1037"⟩, ⟨2384, "DU/2000/1037"⟩, ⟨2445, "DU/1964/94"⟩, ⟨2445, "DU/1994/591"⟩, ⟨2445, "DU/1995/478"⟩, ⟨2445, "DU/1997/554"⟩, ⟨2445, "DU/1997/769"⟩, ⟨2445, "DU/2000/702"⟩, ⟨2446, "DU/1947/20"⟩, ⟨2446, "DU/1964/94"⟩, ⟨2446, "DU/1997/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2344, "DU/1991/512"⟩, ⟨2344, "DU/1994/1"⟩, ⟨2344, "DU/1996/43"⟩, ⟨2344, "DU/1997/153"⟩, ⟨2344, "DU/1997/751"⟩, ⟨2349, "DU/1974/157"⟩, ⟨2349, "DU/1974/231"⟩, ⟨2349, "DU/1984/241"⟩, ⟨2349, "DU/1988/324"⟩, ⟨2349, "DU/1989/21"⟩, ⟨2349, "DU/1989/175"⟩, ⟨2349, "DU/1990/88"⟩, ⟨2349, "DU/1990/464"⟩, ⟨2349, "DU/1994/509"⟩, ⟨2349, "DU/1997/643"⟩, ⟨2349, "DU/1997/882"⟩, ⟨2349, "DU/1997/944"⟩, ⟨2349, "DU/2000/852"⟩, ⟨2352, "DU/1986/202"⟩, ⟨2352, "DU/1995/17"⟩, ⟨2352, "DU/1997/153"⟩, ⟨2355, "DU/1989/175"⟩, ⟨2356, "DU/1997/153"⟩, ⟨2356, "DU/1999/1178"⟩, ⟨2357, "DU/1997/754"⟩, ⟨2357, "DU/1997/933"⟩, ⟨2357, "DU/1997/945"⟩, ⟨2357, "DU/1998/1014"⟩, ⟨2358, "DU/1994/592"⟩, ⟨2358, "DU/2000/992"⟩, ⟨2361, "DU/1995/420"⟩, ⟨2361, "DU/1997/754"⟩, ⟨2364, "DU/1996/410"⟩, ⟨2367, "DU/1997/754"⟩, ⟨2367, "DU/1997/945"⟩, ⟨2367, "DU/2000/270"⟩, ⟨2374, "DU/1999/95"⟩, ⟨2379, "DU/1998/1063"⟩, ⟨2379, "DU/1999/95"⟩, ⟨2445, "DU/1934/502"⟩, ⟨2445, "DU/1946/321"⟩, ⟨2445, "DU/1950/312"⟩, ⟨2445, "DU/1988/326"⟩, ⟨2445, "DU/1990/98"⟩, ⟨2445, "DU/1990/298"⟩, ⟨2445, "DU/1991/155"⟩, ⟨2445, "DU/1991/418"⟩, ⟨2445, "DU/1991/480"⟩, ⟨2445, "DU/1996/43"⟩, ⟨2445, "DU/1997/754"⟩, ⟨2445, "DU/1999/1178"⟩, ⟨2446, "DU/1934/503"⟩, ⟨2446, "DU/1945/224"⟩, ⟨2446, "DU/1946/197"⟩, ⟨2446, "DU/1946/329"⟩, ⟨2446, "DU/1961/319"⟩, ⟨2446, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1037

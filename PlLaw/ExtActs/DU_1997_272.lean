import PlLaw.Ext

/-! DU/1997/272: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_272
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/169" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1970/245" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1971/116" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1976/122" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/291" => .uchylony
  | "DU/1982/81" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1983/99" => .uchylony
  | "DU/1984/242" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/85" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1986/193" => .obowiazujacy
  | "DU/1986/88" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/57" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/223" => .uchylony
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1990/386" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/194" => .uchylony
  | "DU/1991/321" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/6" => .obowiazujacy
  | "DU/1991/80" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/456" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/248" => .uchylony
  | "DU/1993/431" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/68" => .uchylony
  | "DU/1993/78" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1995/475" => .obowiazujacy
  | "DU/1995/564" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/700" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/146" => .uchylony
  | "DU/1996/175" => .uchylony
  | "DU/1996/177" => .uchylony
  | "DU/1996/199" => .uchylony
  | "DU/1996/257" => .uchylony
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1996/636" => .uchylony
  | "DU/1996/646" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1964/93"⟩, ⟨1, "DU/1971/252"⟩, ⟨1, "DU/1982/81"⟩, ⟨1, "DU/1982/147"⟩, ⟨1, "DU/1982/210"⟩, ⟨1, "DU/1989/11"⟩, ⟨1, "DU/1990/198"⟩, ⟨1, "DU/1990/321"⟩, ⟨1, "DU/1991/464"⟩, ⟨1, "DU/1991/496"⟩, ⟨1, "DU/1993/78"⟩, ⟨1, "DU/1994/388"⟩, ⟨1, "DU/1995/417"⟩, ⟨1, "DU/1996/542"⟩, ⟨1, "DU/1996/646"⟩, ⟨1, "DU/1996/703"⟩, ⟨2, "DU/1971/115"⟩, ⟨2, "DU/1985/49"⟩, ⟨2, "DU/1989/192"⟩, ⟨2, "DU/1992/144"⟩, ⟨34, "DU/1972/312"⟩, ⟨34, "DU/1975/234"⟩, ⟨34, "DU/1982/125"⟩, ⟨34, "DU/1983/203"⟩, ⟨34, "DU/1985/100"⟩, ⟨34, "DU/1986/193"⟩, ⟨34, "DU/1988/135"⟩, ⟨34, "DU/1989/180"⟩, ⟨34, "DU/1990/121"⟩, ⟨34, "DU/1990/251"⟩, ⟨34, "DU/1990/422"⟩, ⟨34, "DU/1991/131"⟩, ⟨34, "DU/1991/419"⟩, ⟨34, "DU/1992/101"⟩, ⟨34, "DU/1995/475"⟩, ⟨35, "DU/1991/329"⟩, ⟨35, "DU/1991/444"⟩, ⟨35, "DU/1991/464"⟩, ⟨35, "DU/1993/82"⟩, ⟨35, "DU/1993/280"⟩, ⟨35, "DU/1994/3"⟩, ⟨35, "DU/1994/547"⟩, ⟨35, "DU/1995/791"⟩, ⟨35, "DU/1996/496"⟩, ⟨35, "DU/1996/561"⟩, ⟨35, "DU/1996/775"⟩, ⟨35, "DU/1981/122"⟩, ⟨36, "DU/1981/123"⟩, ⟨36, "DU/1987/181"⟩, ⟨36, "DU/1990/99"⟩, ⟨36, "DU/1991/6"⟩, ⟨36, "DU/1996/110"⟩, ⟨36, "DU/1996/561"⟩, ⟨37, "DU/1985/85"⟩, ⟨37, "DU/1990/206"⟩, ⟨38, "DU/1994/3"⟩, ⟨38, "DU/1996/409"⟩, ⟨38, "DU/1984/268"⟩, ⟨39, "DU/1991/464"⟩, ⟨39, "DU/1992/254"⟩, ⟨39, "DU/1994/3"⟩, ⟨39, "DU/1994/163"⟩, ⟨44, "DU/1990/198"⟩, ⟨44, "DU/1991/179"⟩, ⟨44, "DU/1993/127"⟩, ⟨44, "DU/1993/212"⟩, ⟨44, "DU/1993/646"⟩, ⟨44, "DU/1994/627"⟩, ⟨44, "DU/1995/310"⟩, ⟨44, "DU/1995/426"⟩, ⟨44, "DU/1995/700"⟩, ⟨44, "DU/1995/713"⟩, ⟨44, "DU/1997/44"⟩, ⟨50, "DU/1996/496"⟩, ⟨51, "DU/1991/179"⟩, ⟨52, "DU/1993/211"⟩, ⟨52, "DU/1996/496"⟩, ⟨52, "DU/1997/152"⟩, ⟨59, "DU/1992/254"⟩, ⟨59, "DU/1995/713"⟩, ⟨59, "DU/1996/409"⟩, ⟨59, "DU/1997/72"⟩, ⟨64, "DU/1994/83"⟩, ⟨64, "DU/1994/170"⟩, ⟨65, "DU/1995/433"⟩, ⟨65, "DU/1995/654"⟩, ⟨66, "DU/1994/591"⟩, ⟨66, "DU/1997/183"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1959/169"⟩, ⟨0, "DU/1988/324"⟩, ⟨0, "DU/1991/460"⟩, ⟨1, "DU/1976/122"⟩, ⟨1, "DU/1984/242"⟩, ⟨1, "DU/1985/99"⟩, ⟨1, "DU/1990/464"⟩, ⟨1, "DU/1994/96"⟩, ⟨1, "DU/1994/509"⟩, ⟨2, "DU/1970/245"⟩, ⟨2, "DU/1992/456"⟩, ⟨34, "DU/1971/116"⟩, ⟨34, "DU/1975/91"⟩, ⟨34, "DU/1982/291"⟩, ⟨34, "DU/1983/35"⟩, ⟨34, "DU/1994/96"⟩, ⟨35, "DU/1991/80"⟩, ⟨35, "DU/1994/368"⟩, ⟨35, "DU/1995/2"⟩, ⟨35, "DU/1995/474"⟩, ⟨35, "DU/1996/405"⟩, ⟨36, "DU/1986/88"⟩, ⟨36, "DU/1989/57"⟩, ⟨37, "DU/1983/99"⟩, ⟨37, "DU/1991/450"⟩, ⟨37, "DU/1996/636"⟩, ⟨38, "DU/1993/431"⟩, ⟨39, "DU/1991/194"⟩, ⟨39, "DU/1996/175"⟩, ⟨39, "DU/1996/402"⟩, ⟨39, "DU/1985/170"⟩, ⟨44, "DU/1988/324"⟩, ⟨44, "DU/1990/149"⟩, ⟨44, "DU/1990/504"⟩, ⟨44, "DU/1991/128"⟩, ⟨44, "DU/1991/321"⟩, ⟨44, "DU/1991/452"⟩, ⟨44, "DU/1991/457"⟩, ⟨44, "DU/1991/460"⟩, ⟨44, "DU/1994/96"⟩, ⟨44, "DU/1995/446"⟩, ⟨44, "DU/1996/177"⟩, ⟨44, "DU/1996/199"⟩, ⟨44, "DU/1997/117"⟩, ⟨45, "DU/1990/223"⟩, ⟨45, "DU/1996/146"⟩, ⟨46, "DU/1996/62"⟩, ⟨46, "DU/1990/344"⟩, ⟨49, "DU/1990/386"⟩, ⟨50, "DU/1995/564"⟩, ⟨50, "DU/1990/504"⟩, ⟨51, "DU/1991/452"⟩, ⟨52, "DU/1991/452"⟩, ⟨52, "DU/1993/68"⟩, ⟨58, "DU/1991/460"⟩, ⟨59, "DU/1991/492"⟩, ⟨59, "DU/1994/415"⟩, ⟨63, "DU/1993/248"⟩, ⟨65, "DU/1994/509"⟩, ⟨65, "DU/1996/257"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_272

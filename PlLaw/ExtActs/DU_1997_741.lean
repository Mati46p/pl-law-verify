import PlLaw.Ext

/-! DU/1997/741: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_741
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1945/279" => .obowiazujacy
  | "DU/1945/280" => .uchylony
  | "DU/1958/138" => .uchylony
  | "DU/1958/70" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/159" => .uchylony
  | "DU/1961/30" => .uchylony
  | "DU/1961/47" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1965/102" => .uchylony
  | "DU/1969/159" => .uchylony
  | "DU/1969/216" => .uchylony
  | "DU/1972/192" => .uchylony
  | "DU/1972/193" => .uchylony
  | "DU/1973/282" => .uchylony
  | "DU/1974/64" => .uchylony
  | "DU/1974/84" => .uchylony
  | "DU/1976/122" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/79" => .uchylony
  | "DU/1982/80" => .obowiazujacy
  | "DU/1982/81" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/242" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/349" => .uchylony
  | "DU/1990/175" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/36" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/151" => .obowiazujacy
  | "DU/1991/373" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1992/20" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/40" => .uchylony
  | "DU/1992/406" => .obowiazujacy
  | "DU/1992/455" => .uchylony
  | "DU/1992/74" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1993/182" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/629" => .uchylony
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/118" => .uchylony
  | "DU/1994/201" => .uchylony
  | "DU/1994/285" => .obowiazujacy
  | "DU/1994/294" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/384" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/601" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/645" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/299" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/488" => .uchylony
  | "DU/1995/504" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/102" => .obowiazujacy
  | "DU/1996/245" => .uchylony
  | "DU/1996/268" => .obowiazujacy
  | "DU/1996/33" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/44" => .uchylony
  | "DU/1996/493" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/575" => .uchylony
  | "DU/1996/646" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/242" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/435" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/680" => .uchylony
  | "DU/1997/726" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1920/178"⟩, ⟨12, "DU/1990/198"⟩, ⟨12, "DU/1994/627"⟩, ⟨12, "DU/1982/80"⟩, ⟨13, "DU/1991/444"⟩, ⟨13, "DU/1992/85"⟩, ⟨13, "DU/1992/254"⟩, ⟨13, "DU/1994/3"⟩, ⟨13, "DU/1994/627"⟩, ⟨13, "DU/1995/713"⟩, ⟨13, "DU/1996/409"⟩, ⟨13, "DU/1997/349"⟩, ⟨14, "DU/1995/504"⟩, ⟨14, "DU/1996/268"⟩, ⟨14, "DU/1996/496"⟩, ⟨14, "DU/1996/775"⟩, ⟨14, "DU/1997/349"⟩, ⟨14, "DU/1997/484"⟩, ⟨14, "DU/1991/464"⟩, ⟨15, "DU/1994/627"⟩, ⟨15, "DU/1996/496"⟩, ⟨15, "DU/1996/775"⟩, ⟨47, "DU/1960/168"⟩, ⟨73, "DU/1964/93"⟩, ⟨110, "DU/1990/191"⟩, ⟨110, "DU/1990/253"⟩, ⟨110, "DU/1990/541"⟩, ⟨110, "DU/1991/151"⟩, ⟨110, "DU/1992/20"⟩, ⟨110, "DU/1993/180"⟩, ⟨110, "DU/1994/3"⟩, ⟨110, "DU/1994/285"⟩, ⟨110, "DU/1996/102"⟩, ⟨110, "DU/1996/496"⟩, ⟨110, "DU/1997/43"⟩, ⟨121, "DU/1996/496"⟩, ⟨121, "DU/1997/726"⟩, ⟨136, "DU/1964/93"⟩, ⟨147, "DU/1964/93"⟩, ⟨156, "DU/1960/168"⟩, ⟨173, "DU/1994/388"⟩, ⟨173, "DU/1997/682"⟩, ⟨258, "DU/1964/93"⟩, ⟨389, "DU/1960/168"⟩, ⟨471, "DU/1964/93"⟩, ⟨610, "DU/1960/168"⟩, ⟨617, "DU/1960/168"⟩, ⟨625, "DU/1960/168"⟩, ⟨665, "DU/1964/93"⟩, ⟨714, "DU/1964/93"⟩, ⟨735, "DU/1964/93"⟩, ⟨839, "DU/1960/168"⟩, ⟨965, "DU/1989/11"⟩, ⟨968, "DU/1991/373"⟩, ⟨971, "DU/1964/93"⟩, ⟨981, "DU/1996/561"⟩, ⟨981, "DU/1997/184"⟩, ⟨981, "DU/1997/603"⟩, ⟨981, "DU/1997/673"⟩, ⟨987, "DU/1991/493"⟩, ⟨987, "DU/1994/591"⟩, ⟨987, "DU/1996/407"⟩, ⟨987, "DU/1997/24"⟩, ⟨1001, "DU/1990/36"⟩, ⟨1001, "DU/1990/74"⟩, ⟨1001, "DU/1990/175"⟩, ⟨1001, "DU/1990/198"⟩, ⟨1001, "DU/1991/373"⟩, ⟨1001, "DU/1992/74"⟩, ⟨1001, "DU/1992/406"⟩, ⟨1001, "DU/1993/182"⟩, ⟨1001, "DU/1994/294"⟩, ⟨1001, "DU/1994/419"⟩, ⟨1016, "DU/1964/93"⟩, ⟨1030, "DU/1945/279"⟩, ⟨1038, "DU/1972/312"⟩, ⟨1072, "DU/1989/163"⟩, ⟨1072, "DU/1989/241"⟩, ⟨1072, "DU/1990/198"⟩, ⟨1072, "DU/1996/496"⟩, ⟨1072, "DU/1996/775"⟩, ⟨1072, "DU/1997/349"⟩, ⟨1083, "DU/1964/93"⟩, ⟨1083, "DU/1971/252"⟩, ⟨1083, "DU/1982/81"⟩, ⟨1083, "DU/1982/147"⟩, ⟨1083, "DU/1982/210"⟩, ⟨1083, "DU/1989/11"⟩, ⟨1083, "DU/1990/198"⟩, ⟨1083, "DU/1990/321"⟩, ⟨1083, "DU/1991/464"⟩, ⟨1083, "DU/1991/496"⟩, ⟨1083, "DU/1993/78"⟩, ⟨1083, "DU/1994/388"⟩, ⟨1083, "DU/1995/417"⟩, ⟨1083, "DU/1996/542"⟩, ⟨1083, "DU/1996/646"⟩, ⟨1083, "DU/1996/703"⟩, ⟨1086, "DU/1983/173"⟩, ⟨1086, "DU/1989/192"⟩, ⟨1086, "DU/1990/198"⟩, ⟨1086, "DU/1990/322"⟩, ⟨1086, "DU/1996/496"⟩, ⟨1086, "DU/1997/24"⟩, ⟨1086, "DU/1997/554"⟩, ⟨1090, "DU/1989/163"⟩, ⟨1090, "DU/1989/241"⟩, ⟨1090, "DU/1990/198"⟩, ⟨1090, "DU/1996/496"⟩, ⟨1090, "DU/1996/775"⟩, ⟨1090, "DU/1997/349"⟩, ⟨1096, "DU/1995/654"⟩, ⟨1096, "DU/1996/496"⟩, ⟨1096, "DU/1996/775"⟩, ⟨1096, "DU/1997/507"⟩, ⟨1097, "DU/1996/775"⟩, ⟨1105, "DU/1991/464"⟩, ⟨1105, "DU/1993/212"⟩, ⟨1105, "DU/1994/388"⟩, ⟨1105, "DU/1995/486"⟩, ⟨1105, "DU/1996/496"⟩, ⟨1105, "DU/1996/775"⟩, ⟨1105, "DU/1997/24"⟩, ⟨1105, "DU/1997/44"⟩, ⟨1105, "DU/1997/348"⟩, ⟨1106, "DU/1991/373"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/1996/245"⟩, ⟨12, "DU/1989/349"⟩, ⟨14, "DU/1995/299"⟩, ⟨121, "DU/1994/415"⟩, ⟨371, "DU/1969/159"⟩, ⟨371, "DU/1972/193"⟩, ⟨371, "DU/1974/84"⟩, ⟨371, "DU/1961/159"⟩, ⟨934, "DU/1994/344"⟩, ⟨934, "DU/1994/645"⟩, ⟨934, "DU/1995/488"⟩, ⟨968, "DU/1990/464"⟩, ⟨968, "DU/1992/455"⟩, ⟨968, "DU/1994/201"⟩, ⟨968, "DU/1994/369"⟩, ⟨968, "DU/1994/384"⟩, ⟨968, "DU/1994/601"⟩, ⟨968, "DU/1996/33"⟩, ⟨968, "DU/1997/675"⟩, ⟨981, "DU/1996/575"⟩, ⟨984, "DU/1994/201"⟩, ⟨987, "DU/1997/680"⟩, ⟨1014, "DU/1945/280"⟩, ⟨1030, "DU/1985/99"⟩, ⟨1038, "DU/1974/64"⟩, ⟨1038, "DU/1982/79"⟩, ⟨1038, "DU/1958/138"⟩, ⟨1038, "DU/1961/47"⟩, ⟨1038, "DU/1961/159"⟩, ⟨1038, "DU/1972/192"⟩, ⟨1038, "DU/1969/216"⟩, ⟨1038, "DU/1985/99"⟩, ⟨1038, "DU/1973/282"⟩, ⟨1038, "DU/1958/70"⟩, ⟨1038, "DU/1961/30"⟩, ⟨1072, "DU/1991/446"⟩, ⟨1083, "DU/1976/122"⟩, ⟨1083, "DU/1984/242"⟩, ⟨1083, "DU/1985/99"⟩, ⟨1083, "DU/1990/464"⟩, ⟨1083, "DU/1994/96"⟩, ⟨1083, "DU/1994/509"⟩, ⟨1083, "DU/1997/242"⟩, ⟨1086, "DU/1962/48"⟩, ⟨1087, "DU/1992/40"⟩, ⟨1087, "DU/1996/44"⟩, ⟨1087, "DU/1997/590"⟩, ⟨1087, "DU/1965/102"⟩, ⟨1090, "DU/1991/446"⟩, ⟨1097, "DU/1996/493"⟩, ⟨1105, "DU/1991/127"⟩, ⟨1105, "DU/1991/446"⟩, ⟨1105, "DU/1993/629"⟩, ⟨1105, "DU/1994/96"⟩, ⟨1105, "DU/1994/118"⟩, ⟨1105, "DU/1994/384"⟩, ⟨1105, "DU/1994/415"⟩, ⟨1105, "DU/1994/601"⟩, ⟨1105, "DU/1996/33"⟩, ⟨1105, "DU/1996/405"⟩, ⟨1105, "DU/1997/435"⟩, ⟨1105, "DU/1985/99"⟩, ⟨1106, "DU/1990/464"⟩, ⟨1106, "DU/1992/455"⟩, ⟨1106, "DU/1994/201"⟩, ⟨1106, "DU/1994/369"⟩, ⟨1106, "DU/1994/384"⟩, ⟨1106, "DU/1994/601"⟩, ⟨1106, "DU/1996/33"⟩, ⟨1106, "DU/1997/675"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_741

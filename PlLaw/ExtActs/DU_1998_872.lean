import PlLaw.Ext

/-! DU/1998/872: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_872
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/113" => .uchylony
  | "DU/1958/224" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/51" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/6" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/123" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/372" => .uchylony
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1991/491" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/196" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/323" => .obowiazujacy
  | "DU/1994/324" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/480" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/692" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/329" => .uchylony
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1120" => .uchylony
  | "DU/1997/128" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/224" => .uchylony
  | "DU/1997/225" => .obowiazujacy
  | "DU/1997/251" => .obowiazujacy
  | "DU/1997/296" => .uchylony
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/357" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/509" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/692" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1997/882" => .uchylony
  | "DU/1997/885" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/176" => .uchylony
  | "DU/1998/375" => .obowiazujacy
  | "DU/1998/431" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/603" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/684" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/860" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1998/576"⟩, ⟨4, "DU/1998/578"⟩, ⟨5, "DU/1998/603"⟩, ⟨5, "DU/1998/656"⟩, ⟨6, "DU/1998/668"⟩, ⟨10, "DU/1990/179"⟩, ⟨10, "DU/1991/461"⟩, ⟨10, "DU/1992/254"⟩, ⟨10, "DU/1994/214"⟩, ⟨10, "DU/1995/515"⟩, ⟨10, "DU/1996/269"⟩, ⟨10, "DU/1996/496"⟩, ⟨10, "DU/1997/499"⟩, ⟨10, "DU/1997/554"⟩, ⟨10, "DU/1997/779"⟩, ⟨10, "DU/1997/943"⟩, ⟨10, "DU/1998/668"⟩, ⟨10, "DU/1991/400"⟩, ⟨10, "DU/1992/86"⟩, ⟨10, "DU/1996/723"⟩, ⟨17, "DU/1996/492"⟩, ⟨17, "DU/1996/775"⟩, ⟨17, "DU/1997/943"⟩, ⟨223, "DU/1994/414"⟩, ⟨223, "DU/1996/465"⟩, ⟨223, "DU/1996/496"⟩, ⟨223, "DU/1996/680"⟩, ⟨223, "DU/1997/554"⟩, ⟨223, "DU/1997/726"⟩, ⟨223, "DU/1998/118"⟩, ⟨223, "DU/1998/668"⟩, ⟨253, "DU/1996/496"⟩, ⟨253, "DU/1997/943"⟩, ⟨253, "DU/1998/759"⟩, ⟨253, "DU/1991/425"⟩, ⟨261, "DU/1998/668"⟩, ⟨261, "DU/1991/425"⟩, ⟨279, "DU/1974/141"⟩, ⟨293, "DU/1982/214"⟩, ⟨293, "DU/1984/187"⟩, ⟨293, "DU/1988/132"⟩, ⟨293, "DU/1989/178"⟩, ⟨293, "DU/1990/121"⟩, ⟨293, "DU/1991/234"⟩, ⟨293, "DU/1991/400"⟩, ⟨293, "DU/1991/425"⟩, ⟨293, "DU/1992/254"⟩, ⟨293, "DU/1992/451"⟩, ⟨293, "DU/1994/704"⟩, ⟨293, "DU/1995/640"⟩, ⟨293, "DU/1996/496"⟩, ⟨293, "DU/1997/604"⟩, ⟨293, "DU/1997/943"⟩, ⟨293, "DU/1998/860"⟩, ⟨294, "DU/1992/84"⟩, ⟨294, "DU/1996/110"⟩, ⟨321, "DU/1960/168"⟩, ⟨339, "DU/1989/154"⟩, ⟨339, "DU/1990/321"⟩, ⟨339, "DU/1991/425"⟩, ⟨339, "DU/1991/459"⟩, ⟨339, "DU/1993/34"⟩, ⟨339, "DU/1994/3"⟩, ⟨339, "DU/1997/943"⟩, ⟨339, "DU/1998/375"⟩, ⟨339, "DU/1998/668"⟩, ⟨339, "DU/1998/757"⟩, ⟨340, "DU/1989/155"⟩, ⟨340, "DU/1990/321"⟩, ⟨340, "DU/1991/425"⟩, ⟨340, "DU/1993/34"⟩, ⟨340, "DU/1998/375"⟩, ⟨341, "DU/1991/287"⟩, ⟨341, "DU/1991/425"⟩, ⟨341, "DU/1993/34"⟩, ⟨341, "DU/1994/3"⟩, ⟨341, "DU/1998/375"⟩, ⟨341, "DU/1998/668"⟩, ⟨341, "DU/1998/756"⟩, ⟨342, "DU/1994/323"⟩, ⟨342, "DU/1998/375"⟩, ⟨342, "DU/1998/668"⟩, ⟨342, "DU/1998/756"⟩, ⟨343, "DU/1994/324"⟩, ⟨343, "DU/1998/375"⟩, ⟨343, "DU/1998/668"⟩, ⟨344, "DU/1995/480"⟩, ⟨344, "DU/1998/375"⟩, ⟨344, "DU/1998/668"⟩, ⟨344, "DU/1998/756"⟩, ⟨345, "DU/1997/251"⟩, ⟨345, "DU/1998/375"⟩, ⟨345, "DU/1998/668"⟩, ⟨348, "DU/1996/775"⟩, ⟨348, "DU/1997/770"⟩, ⟨385, "DU/1996/496"⟩, ⟨385, "DU/1996/622"⟩, ⟨385, "DU/1997/770"⟩, ⟨385, "DU/1998/668"⟩, ⟨419, "DU/1992/78"⟩, ⟨419, "DU/1993/127"⟩, ⟨419, "DU/1995/426"⟩, ⟨419, "DU/1996/189"⟩, ⟨419, "DU/1996/680"⟩, ⟨419, "DU/1997/926"⟩, ⟨419, "DU/1997/943"⟩, ⟨419, "DU/1966/151"⟩, ⟨426, "DU/1989/163"⟩, ⟨426, "DU/1989/241"⟩, ⟨426, "DU/1990/198"⟩, ⟨426, "DU/1996/496"⟩, ⟨426, "DU/1996/775"⟩, ⟨426, "DU/1997/349"⟩, ⟨426, "DU/1997/741"⟩, ⟨426, "DU/1997/770"⟩, ⟨426, "DU/1998/668"⟩, ⟨427, "DU/1982/230"⟩, ⟨427, "DU/1984/184"⟩, ⟨427, "DU/1987/180"⟩, ⟨427, "DU/1989/192"⟩, ⟨427, "DU/1990/198"⟩, ⟨427, "DU/1990/431"⟩, ⟨427, "DU/1991/419"⟩, ⟨427, "DU/1993/184"⟩, ⟨427, "DU/1996/593"⟩, ⟨427, "DU/1997/554"⟩, ⟨427, "DU/1997/732"⟩, ⟨427, "DU/1997/770"⟩, ⟨427, "DU/1998/668"⟩, ⟨430, "DU/1997/225"⟩, ⟨430, "DU/1997/403"⟩, ⟨430, "DU/1997/569"⟩, ⟨430, "DU/1997/692"⟩, ⟨430, "DU/1997/770"⟩, ⟨430, "DU/1997/776"⟩, ⟨430, "DU/1998/431"⟩, ⟨430, "DU/1998/668"⟩, ⟨450, "DU/1996/261"⟩, ⟨450, "DU/1996/496"⟩, ⟨450, "DU/1996/622"⟩, ⟨450, "DU/1997/43"⟩, ⟨450, "DU/1997/679"⟩, ⟨450, "DU/1997/686"⟩, ⟨450, "DU/1997/734"⟩, ⟨450, "DU/1997/775"⟩, ⟨450, "DU/1990/95"⟩, ⟨470, "DU/1997/741"⟩, ⟨470, "DU/1998/668"⟩, ⟨478, "DU/1997/602"⟩, ⟨478, "DU/1997/779"⟩, ⟨478, "DU/1997/1086"⟩, ⟨478, "DU/1998/668"⟩, ⟨481, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1998/577"⟩, ⟨8, "DU/1998/176"⟩, ⟨8, "DU/1990/123"⟩, ⟨10, "DU/1991/422"⟩, ⟨10, "DU/1995/17"⟩, ⟨10, "DU/1995/163"⟩, ⟨10, "DU/1997/153"⟩, ⟨10, "DU/1997/680"⟩, ⟨76, "DU/1997/224"⟩, ⟨76, "DU/1997/780"⟩, ⟨76, "DU/1997/1120"⟩, ⟨76, "DU/1995/692"⟩, ⟨253, "DU/1996/329"⟩, ⟨253, "DU/1997/153"⟩, ⟨261, "DU/1997/357"⟩, ⟨293, "DU/1989/24"⟩, ⟨293, "DU/1996/402"⟩, ⟨293, "DU/1997/882"⟩, ⟨294, "DU/1990/19"⟩, ⟨294, "DU/1990/59"⟩, ⟨294, "DU/1990/298"⟩, ⟨294, "DU/1991/372"⟩, ⟨294, "DU/1991/457"⟩, ⟨294, "DU/1991/491"⟩, ⟨294, "DU/1994/1"⟩, ⟨339, "DU/1990/297"⟩, ⟨339, "DU/1990/504"⟩, ⟨339, "DU/1997/153"⟩, ⟨339, "DU/1997/590"⟩, ⟨340, "DU/1990/297"⟩, ⟨340, "DU/1990/504"⟩, ⟨348, "DU/1996/405"⟩, ⟨348, "DU/1997/509"⟩, ⟨385, "DU/1994/196"⟩, ⟨385, "DU/1995/446"⟩, ⟨385, "DU/1997/296"⟩, ⟨385, "DU/1997/592"⟩, ⟨385, "DU/1997/885"⟩, ⟨385, "DU/1980/6"⟩, ⟨418, "DU/1997/224"⟩, ⟨418, "DU/1997/780"⟩, ⟨418, "DU/1997/1120"⟩, ⟨418, "DU/1995/692"⟩, ⟨419, "DU/1991/161"⟩, ⟨426, "DU/1991/446"⟩, ⟨427, "DU/1991/321"⟩, ⟨430, "DU/1997/128"⟩, ⟨430, "DU/1997/153"⟩, ⟨430, "DU/1998/684"⟩, ⟨430, "DU/1995/1"⟩, ⟨450, "DU/1996/74"⟩, ⟨480, "DU/1949/113"⟩, ⟨480, "DU/1958/224"⟩, ⟨480, "DU/1988/324"⟩, ⟨481, "DU/1964/51"⟩, ⟨482, "DU/1997/224"⟩, ⟨482, "DU/1997/780"⟩, ⟨482, "DU/1997/1120"⟩, ⟨482, "DU/1995/692"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_872

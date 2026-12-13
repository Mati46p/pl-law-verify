import PlLaw.Ext

/-! DU/1998/1126: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1126
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1955/314" => .uchylony
  | "DU/1956/43" => .uchylony
  | "DU/1957/42" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1978/130" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1980/18" => .obowiazujacy
  | "DU/1980/26" => .uchylony
  | "DU/1981/23" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/185" => .uchylony
  | "DU/1984/183" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/276" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/107" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/199" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1991/513" => .uchylony
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1994/165" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/471" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/1996/315" => .obowiazujacy
  | "DU/1996/329" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1042" => .obowiazujacy
  | "DU/1997/128" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/495" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/589" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/677" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/692" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/366" => .uchylony
  | "DU/1998/414" => .uchylony
  | "DU/1998/431" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/684" => .uchylony
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1980/18"⟩, ⟨0, "DU/1985/100"⟩, ⟨0, "DU/1989/178"⟩, ⟨0, "DU/1990/199"⟩, ⟨1, "DU/1986/228"⟩, ⟨1, "DU/1987/123"⟩, ⟨1, "DU/1987/186"⟩, ⟨1, "DU/1989/107"⟩, ⟨1, "DU/1990/201"⟩, ⟨1, "DU/1994/593"⟩, ⟨1, "DU/1996/189"⟩, ⟨1, "DU/1996/496"⟩, ⟨1, "DU/1997/471"⟩, ⟨1, "DU/1997/926"⟩, ⟨1, "DU/1960/168"⟩, ⟨67, "DU/1992/78"⟩, ⟨67, "DU/1993/127"⟩, ⟨67, "DU/1995/426"⟩, ⟨67, "DU/1996/189"⟩, ⟨67, "DU/1996/680"⟩, ⟨67, "DU/1997/926"⟩, ⟨67, "DU/1997/943"⟩, ⟨67, "DU/1966/151"⟩, ⟨95, "DU/1992/174"⟩, ⟨95, "DU/1992/254"⟩, ⟨95, "DU/1996/56"⟩, ⟨95, "DU/1996/496"⟩, ⟨95, "DU/1997/31"⟩, ⟨95, "DU/1997/554"⟩, ⟨95, "DU/1997/770"⟩, ⟨134, "DU/1978/130"⟩, ⟨137, "DU/1980/18"⟩, ⟨137, "DU/1985/100"⟩, ⟨137, "DU/1990/60"⟩, ⟨137, "DU/1990/199"⟩, ⟨137, "DU/1996/350"⟩, ⟨137, "DU/1997/943"⟩, ⟨143, "DU/1989/178"⟩, ⟨143, "DU/1996/110"⟩, ⟨143, "DU/1996/496"⟩, ⟨143, "DU/1998/717"⟩, ⟨146, "DU/1985/60"⟩, ⟨146, "DU/1988/132"⟩, ⟨146, "DU/1989/192"⟩, ⟨146, "DU/1990/198"⟩, ⟨146, "DU/1993/212"⟩, ⟨146, "DU/1994/627"⟩, ⟨146, "DU/1997/31"⟩, ⟨146, "DU/1997/497"⟩, ⟨146, "DU/1998/668"⟩, ⟨147, "DU/1989/163"⟩, ⟨147, "DU/1989/241"⟩, ⟨147, "DU/1990/198"⟩, ⟨147, "DU/1996/496"⟩, ⟨147, "DU/1996/775"⟩, ⟨147, "DU/1997/349"⟩, ⟨147, "DU/1997/741"⟩, ⟨147, "DU/1997/770"⟩, ⟨147, "DU/1998/668"⟩, ⟨148, "DU/1996/261"⟩, ⟨148, "DU/1996/496"⟩, ⟨148, "DU/1996/622"⟩, ⟨148, "DU/1997/43"⟩, ⟨148, "DU/1997/679"⟩, ⟨148, "DU/1997/686"⟩, ⟨148, "DU/1997/734"⟩, ⟨148, "DU/1997/775"⟩, ⟨148, "DU/1990/95"⟩, ⟨178, "DU/1990/253"⟩, ⟨178, "DU/1997/43"⟩, ⟨178, "DU/1998/1118"⟩, ⟨196, "DU/1990/198"⟩, ⟨196, "DU/1990/253"⟩, ⟨196, "DU/1991/425"⟩, ⟨196, "DU/1991/464"⟩, ⟨196, "DU/1996/542"⟩, ⟨196, "DU/1997/769"⟩, ⟨199, "DU/1998/668"⟩, ⟨199, "DU/1998/756"⟩, ⟨199, "DU/1998/1118"⟩, ⟨216, "DU/1991/351"⟩, ⟨216, "DU/1994/414"⟩, ⟨216, "DU/1996/496"⟩, ⟨216, "DU/1997/725"⟩, ⟨216, "DU/1997/770"⟩, ⟨216, "DU/1998/668"⟩, ⟨217, "DU/1996/496"⟩, ⟨217, "DU/1997/943"⟩, ⟨217, "DU/1998/759"⟩, ⟨217, "DU/1991/425"⟩, ⟨225, "DU/1992/254"⟩, ⟨225, "DU/1994/150"⟩, ⟨225, "DU/1994/547"⟩, ⟨225, "DU/1995/261"⟩, ⟨225, "DU/1996/460"⟩, ⟨226, "DU/1997/255"⟩, ⟨226, "DU/1997/403"⟩, ⟨226, "DU/1997/569"⟩, ⟨226, "DU/1997/692"⟩, ⟨226, "DU/1997/770"⟩, ⟨226, "DU/1997/776"⟩, ⟨226, "DU/1998/431"⟩, ⟨226, "DU/1998/668"⟩, ⟨226, "DU/1998/887"⟩, ⟨227, "DU/1995/59"⟩, ⟨227, "DU/1996/315"⟩, ⟨227, "DU/1997/484"⟩, ⟨227, "DU/1997/589"⟩, ⟨227, "DU/1997/770"⟩, ⟨227, "DU/1998/966"⟩, ⟨227, "DU/1998/1016"⟩, ⟨227, "DU/1998/1116"⟩, ⟨235, "DU/1995/515"⟩, ⟨235, "DU/1997/471"⟩, ⟨235, "DU/1997/679"⟩, ⟨235, "DU/1997/971"⟩, ⟨242, "DU/1996/3"⟩, ⟨242, "DU/1997/770"⟩, ⟨242, "DU/1998/668"⟩, ⟨247, "DU/1997/679"⟩, ⟨248, "DU/1996/492"⟩, ⟨248, "DU/1996/775"⟩, ⟨248, "DU/1997/943"⟩, ⟨248, "DU/1998/1122"⟩, ⟨251, "DU/1997/348"⟩, ⟨251, "DU/1997/1042"⟩, ⟨251, "DU/1998/594"⟩, ⟨251, "DU/1998/668"⟩, ⟨255, "DU/1998/668"⟩, ⟨256, "DU/1997/679"⟩, ⟨256, "DU/1998/715"⟩, ⟨263, "DU/1997/776"⟩, ⟨263, "DU/1997/1082"⟩, ⟨263, "DU/1998/628"⟩, ⟨263, "DU/1998/668"⟩, ⟨263, "DU/1998/887"⟩, ⟨263, "DU/1998/1019"⟩, ⟨263, "DU/1998/1118"⟩, ⟨273, "DU/1998/576"⟩, ⟨273, "DU/1998/1060"⟩, ⟨276, "DU/1998/668"⟩, ⟨276, "DU/1998/1115"⟩, ⟨291, "DU/1998/872"⟩, ⟨299, "DU/1998/887"⟩, ⟨299, "DU/1998/1118"⟩, ⟨312, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1955/314"⟩, ⟨0, "DU/1956/43"⟩, ⟨0, "DU/1957/42"⟩, ⟨1, "DU/1980/26"⟩, ⟨1, "DU/1980/111"⟩, ⟨1, "DU/1982/55"⟩, ⟨1, "DU/1982/289"⟩, ⟨1, "DU/1983/185"⟩, ⟨1, "DU/1984/183"⟩, ⟨1, "DU/1991/442"⟩, ⟨1, "DU/1991/513"⟩, ⟨1, "DU/1995/1"⟩, ⟨1, "DU/1995/368"⟩, ⟨1, "DU/1997/643"⟩, ⟨1, "DU/1997/944"⟩, ⟨67, "DU/1991/161"⟩, ⟨95, "DU/1992/16"⟩, ⟨95, "DU/1994/165"⟩, ⟨95, "DU/1996/44"⟩, ⟨95, "DU/1997/153"⟩, ⟨95, "DU/1997/495"⟩, ⟨95, "DU/1997/944"⟩, ⟨95, "DU/1998/1114"⟩, ⟨95, "DU/1967/220"⟩, ⟨143, "DU/1985/276"⟩, ⟨143, "DU/1981/23"⟩, ⟨146, "DU/1991/332"⟩, ⟨146, "DU/1997/677"⟩, ⟨146, "DU/1997/780"⟩, ⟨147, "DU/1991/446"⟩, ⟨148, "DU/1996/74"⟩, ⟨148, "DU/1998/1014"⟩, ⟨178, "DU/1990/124"⟩, ⟨178, "DU/1994/471"⟩, ⟨178, "DU/1997/153"⟩, ⟨196, "DU/1990/506"⟩, ⟨196, "DU/1991/492"⟩, ⟨196, "DU/1995/446"⟩, ⟨199, "DU/1998/414"⟩, ⟨199, "DU/1990/506"⟩, ⟨216, "DU/1994/96"⟩, ⟨217, "DU/1996/329"⟩, ⟨217, "DU/1997/153"⟩, ⟨225, "DU/1994/368"⟩, ⟨226, "DU/1997/128"⟩, ⟨226, "DU/1997/153"⟩, ⟨226, "DU/1998/684"⟩, ⟨226, "DU/1998/1112"⟩, ⟨226, "DU/1995/1"⟩, ⟨227, "DU/1996/402"⟩, ⟨227, "DU/1997/153"⟩, ⟨227, "DU/1997/883"⟩, ⟨235, "DU/1995/368"⟩, ⟨235, "DU/1997/739"⟩, ⟨247, "DU/1996/402"⟩, ⟨247, "DU/1998/366"⟩, ⟨255, "DU/1997/739"⟩, ⟨273, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1126

import PlLaw.Ext

/-! DU/1997/602: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_602
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/117" => .uchylony
  | "DU/1979/98" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/114" => .uchylony
  | "DU/1992/41" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/692" => .uchylony
  | "DU/1995/700" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/177" => .uchylony
  | "DU/1996/199" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/224" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨674, "DU/1979/98"⟩, ⟨1266, "DU/1971/114"⟩, ⟨1266, "DU/1982/125"⟩, ⟨1266, "DU/1983/203"⟩, ⟨1266, "DU/1985/60"⟩, ⟨1266, "DU/1985/100"⟩, ⟨1266, "DU/1986/193"⟩, ⟨1266, "DU/1988/135"⟩, ⟨1266, "DU/1989/180"⟩, ⟨1266, "DU/1990/422"⟩, ⟨1266, "DU/1992/101"⟩, ⟨1266, "DU/1994/600"⟩, ⟨1266, "DU/1995/29"⟩, ⟨1266, "DU/1995/310"⟩, ⟨1266, "DU/1997/349"⟩, ⟨1266, "DU/1997/539"⟩, ⟨1267, "DU/1985/100"⟩, ⟨1268, "DU/1990/198"⟩, ⟨1268, "DU/1991/179"⟩, ⟨1268, "DU/1993/127"⟩, ⟨1268, "DU/1993/212"⟩, ⟨1268, "DU/1993/646"⟩, ⟨1268, "DU/1994/627"⟩, ⟨1268, "DU/1995/310"⟩, ⟨1268, "DU/1995/426"⟩, ⟨1268, "DU/1995/700"⟩, ⟨1268, "DU/1995/713"⟩, ⟨1268, "DU/1997/44"⟩, ⟨1268, "DU/1997/272"⟩, ⟨1268, "DU/1997/348"⟩, ⟨1268, "DU/1997/471"⟩, ⟨1268, "DU/1997/554"⟩, ⟨1302, "DU/1995/515"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1266, "DU/1981/124"⟩, ⟨1266, "DU/1983/35"⟩, ⟨1266, "DU/1984/275"⟩, ⟨1266, "DU/1988/324"⟩, ⟨1266, "DU/1990/297"⟩, ⟨1266, "DU/1990/504"⟩, ⟨1266, "DU/1991/332"⟩, ⟨1266, "DU/1991/408"⟩, ⟨1266, "DU/1997/369"⟩, ⟨1267, "DU/1971/117"⟩, ⟨1267, "DU/1991/321"⟩, ⟨1268, "DU/1988/324"⟩, ⟨1268, "DU/1990/149"⟩, ⟨1268, "DU/1990/504"⟩, ⟨1268, "DU/1991/128"⟩, ⟨1268, "DU/1991/321"⟩, ⟨1268, "DU/1991/452"⟩, ⟨1268, "DU/1991/457"⟩, ⟨1268, "DU/1991/460"⟩, ⟨1268, "DU/1994/96"⟩, ⟨1268, "DU/1995/446"⟩, ⟨1268, "DU/1996/177"⟩, ⟨1268, "DU/1996/199"⟩, ⟨1268, "DU/1997/117"⟩, ⟨1268, "DU/1997/369"⟩, ⟨1274, "DU/1997/224"⟩, ⟨1274, "DU/1995/692"⟩, ⟨1302, "DU/1992/41"⟩, ⟨1302, "DU/1992/114"⟩, ⟨1302, "DU/1983/35"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_602

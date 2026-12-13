import PlLaw.Ext

/-! DU/1997/926: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_926
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/92" => .uchylony
  | "DU/1958/398" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/166" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/250" => .uchylony
  | "DU/1975/56" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1980/26" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/185" => .uchylony
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/103" => .uchylony
  | "DU/1984/183" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/100" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/107" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/23" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1990/503" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/84" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/458" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/513" => .uchylony
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/341" => .uchylony
  | "DU/1992/359" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/344" => .uchylony
  | "DU/1993/416" => .uchylony
  | "DU/1993/431" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/486" => .uchylony
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1993/600" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/160" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/472" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/615" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/670" => .uchylony
  | "DU/1994/685" => .uchylony
  | "DU/1994/703" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/368" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/564" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/641" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/692" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1995/794" => .uchylony
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/357" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/406" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/61" => .uchylony
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1996/647" => .uchylony
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1996/720" => .obowiazujacy
  | "DU/1996/774" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/119" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/485" => .uchylony
  | "DU/1997/503" => .uchylony
  | "DU/1997/538" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/643" => .uchylony
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/722" => .uchylony
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/89" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨311, "DU/1964/93"⟩, ⟨312, "DU/1964/93"⟩, ⟨325, "DU/1964/93"⟩, ⟨326, "DU/1964/93"⟩, ⟨499, "DU/1964/93"⟩, ⟨530, "DU/1964/93"⟩, ⟨834, "DU/1960/168"⟩, ⟨835, "DU/1960/168"⟩, ⟨975, "DU/1960/168"⟩, ⟨1183, "DU/1964/93"⟩, ⟨1389, "DU/1960/168"⟩, ⟨1434, "DU/1986/228"⟩, ⟨1434, "DU/1987/123"⟩, ⟨1434, "DU/1987/186"⟩, ⟨1434, "DU/1989/107"⟩, ⟨1434, "DU/1990/201"⟩, ⟨1434, "DU/1994/593"⟩, ⟨1434, "DU/1996/189"⟩, ⟨1434, "DU/1996/496"⟩, ⟨1434, "DU/1997/471"⟩, ⟨1434, "DU/1960/168"⟩, ⟨1438, "DU/1992/78"⟩, ⟨1438, "DU/1993/127"⟩, ⟨1438, "DU/1995/426"⟩, ⟨1438, "DU/1996/189"⟩, ⟨1438, "DU/1996/680"⟩, ⟨1438, "DU/1966/151"⟩, ⟨1439, "DU/1997/926"⟩, ⟨1442, "DU/1985/100"⟩, ⟨1442, "DU/1992/85"⟩, ⟨1442, "DU/1996/621"⟩, ⟨1442, "DU/1996/720"⟩, ⟨1442, "DU/1997/770"⟩, ⟨1443, "DU/1982/147"⟩, ⟨1443, "DU/1991/92"⟩, ⟨1443, "DU/1991/496"⟩, ⟨1443, "DU/1994/388"⟩, ⟨1443, "DU/1996/499"⟩, ⟨1443, "DU/1997/752"⟩, ⟨1444, "DU/1983/207"⟩, ⟨1449, "DU/1994/3"⟩, ⟨1449, "DU/1996/409"⟩, ⟨1449, "DU/1997/272"⟩, ⟨1449, "DU/1984/268"⟩, ⟨1450, "DU/1993/29"⟩, ⟨1450, "DU/1993/127"⟩, ⟨1450, "DU/1993/646"⟩, ⟨1450, "DU/1994/591"⟩, ⟨1450, "DU/1995/654"⟩, ⟨1450, "DU/1996/406"⟩, ⟨1450, "DU/1996/496"⟩, ⟨1450, "DU/1996/703"⟩, ⟨1450, "DU/1997/554"⟩, ⟨1450, "DU/1997/769"⟩, ⟨1454, "DU/1989/443"⟩, ⟨1454, "DU/1992/86"⟩, ⟨1454, "DU/1995/433"⟩, ⟨1458, "DU/1996/496"⟩, ⟨1458, "DU/1997/272"⟩, ⟨1458, "DU/1997/554"⟩, ⟨1458, "DU/1997/770"⟩, ⟨1459, "DU/1994/591"⟩, ⟨1459, "DU/1995/601"⟩, ⟨1459, "DU/1995/640"⟩, ⟨1459, "DU/1996/496"⟩, ⟨1459, "DU/1996/621"⟩, ⟨1459, "DU/1997/348"⟩, ⟨1459, "DU/1997/484"⟩, ⟨1459, "DU/1997/770"⟩, ⟨1459, "DU/1997/775"⟩, ⟨1463, "DU/1993/646"⟩, ⟨1463, "DU/1994/163"⟩, ⟨1463, "DU/1994/419"⟩, ⟨1463, "DU/1994/547"⟩, ⟨1463, "DU/1994/626"⟩, ⟨1463, "DU/1995/25"⟩, ⟨1463, "DU/1995/654"⟩, ⟨1463, "DU/1996/395"⟩, ⟨1463, "DU/1996/638"⟩, ⟨1463, "DU/1996/686"⟩, ⟨1463, "DU/1996/776"⟩, ⟨1463, "DU/1997/164"⟩, ⟨1463, "DU/1997/770"⟩, ⟨1463, "DU/1997/776"⟩, ⟨1463, "DU/1991/350"⟩, ⟨1468, "DU/1997/926"⟩, ⟨1470, "DU/1992/85"⟩, ⟨1470, "DU/1996/496"⟩, ⟨1470, "DU/1996/720"⟩, ⟨1470, "DU/1997/105"⟩, ⟨1470, "DU/1997/770"⟩, ⟨1472, "DU/1997/926"⟩, ⟨1472, "DU/1960/168"⟩, ⟨1478, "DU/1960/168"⟩, ⟨1480, "DU/1993/646"⟩, ⟨1480, "DU/1994/163"⟩, ⟨1480, "DU/1994/406"⟩, ⟨1480, "DU/1994/419"⟩, ⟨1480, "DU/1994/547"⟩, ⟨1480, "DU/1994/627"⟩, ⟨1480, "DU/1995/25"⟩, ⟨1480, "DU/1995/433"⟩, ⟨1480, "DU/1995/478"⟩, ⟨1480, "DU/1995/654"⟩, ⟨1480, "DU/1995/704"⟩, ⟨1480, "DU/1996/639"⟩, ⟨1480, "DU/1996/686"⟩, ⟨1480, "DU/1997/44"⟩, ⟨1480, "DU/1997/484"⟩, ⟨1480, "DU/1997/770"⟩, ⟨1480, "DU/1997/776"⟩, ⟨1480, "DU/1992/86"⟩, ⟨1482, "DU/1997/926"⟩, ⟨1483, "DU/1993/127"⟩, ⟨1483, "DU/1996/496"⟩, ⟨1483, "DU/1996/621"⟩, ⟨1483, "DU/1997/770"⟩, ⟨1486, "DU/1997/926"⟩, ⟨1487, "DU/1993/127"⟩, ⟨1487, "DU/1995/702"⟩, ⟨1487, "DU/1997/776"⟩, ⟨1490, "DU/1995/601"⟩, ⟨1490, "DU/1996/704"⟩, ⟨1490, "DU/1997/484"⟩, ⟨1490, "DU/1997/734"⟩, ⟨1490, "DU/1997/770"⟩, ⟨1494, "DU/1996/561"⟩, ⟨1494, "DU/1996/775"⟩, ⟨1494, "DU/1997/184"⟩, ⟨1494, "DU/1997/603"⟩, ⟨1494, "DU/1997/673"⟩, ⟨1494, "DU/1997/770"⟩, ⟨1522, "DU/1960/168"⟩, ⟨1523, "DU/1960/168"⟩, ⟨1524, "DU/1960/168"⟩, ⟨1525, "DU/1960/168"⟩, ⟨1541, "DU/1993/646"⟩, ⟨1541, "DU/1995/25"⟩, ⟨1541, "DU/1995/426"⟩, ⟨1541, "DU/1997/770"⟩, ⟨1544, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1434, "DU/1980/26"⟩, ⟨1434, "DU/1980/111"⟩, ⟨1434, "DU/1982/55"⟩, ⟨1434, "DU/1982/289"⟩, ⟨1434, "DU/1983/185"⟩, ⟨1434, "DU/1984/183"⟩, ⟨1434, "DU/1991/442"⟩, ⟨1434, "DU/1991/513"⟩, ⟨1434, "DU/1995/1"⟩, ⟨1434, "DU/1995/368"⟩, ⟨1434, "DU/1997/643"⟩, ⟨1438, "DU/1991/161"⟩, ⟨1438, "DU/1995/692"⟩, ⟨1442, "DU/1984/103"⟩, ⟨1442, "DU/1990/84"⟩, ⟨1442, "DU/1990/503"⟩, ⟨1442, "DU/1991/442"⟩, ⟨1442, "DU/1991/458"⟩, ⟨1442, "DU/1992/341"⟩, ⟨1442, "DU/1994/160"⟩, ⟨1442, "DU/1994/615"⟩, ⟨1442, "DU/1994/703"⟩, ⟨1442, "DU/1995/641"⟩, ⟨1442, "DU/1996/640"⟩, ⟨1442, "DU/1997/449"⟩, ⟨1442, "DU/1997/485"⟩, ⟨1442, "DU/1997/643"⟩, ⟨1444, "DU/1997/89"⟩, ⟨1449, "DU/1993/431"⟩, ⟨1450, "DU/1992/359"⟩, ⟨1450, "DU/1994/369"⟩, ⟨1450, "DU/1995/18"⟩, ⟨1450, "DU/1996/61"⟩, ⟨1450, "DU/1996/357"⟩, ⟨1450, "DU/1997/117"⟩, ⟨1450, "DU/1997/119"⟩, ⟨1450, "DU/1997/449"⟩, ⟨1450, "DU/1989/21"⟩, ⟨1454, "DU/1989/23"⟩, ⟨1454, "DU/1993/50"⟩, ⟨1454, "DU/1997/751"⟩, ⟨1458, "DU/1995/564"⟩, ⟨1458, "DU/1997/675"⟩, ⟨1458, "DU/1990/504"⟩, ⟨1459, "DU/1993/344"⟩, ⟨1459, "DU/1994/344"⟩, ⟨1459, "DU/1994/685"⟩, ⟨1459, "DU/1995/390"⟩, ⟨1459, "DU/1996/402"⟩, ⟨1459, "DU/1996/647"⟩, ⟨1459, "DU/1997/883"⟩, ⟨1459, "DU/1991/18"⟩, ⟨1463, "DU/1993/416"⟩, ⟨1463, "DU/1994/602"⟩, ⟨1463, "DU/1997/153"⟩, ⟨1463, "DU/1997/449"⟩, ⟨1463, "DU/1997/538"⟩, ⟨1463, "DU/1997/592"⟩, ⟨1470, "DU/1991/442"⟩, ⟨1470, "DU/1997/449"⟩, ⟨1480, "DU/1993/482"⟩, ⟨1480, "DU/1994/2"⟩, ⟨1480, "DU/1994/368"⟩, ⟨1480, "DU/1994/602"⟩, ⟨1480, "DU/1996/113"⟩, ⟨1480, "DU/1996/146"⟩, ⟨1480, "DU/1996/405"⟩, ⟨1480, "DU/1997/153"⟩, ⟨1480, "DU/1997/592"⟩, ⟨1480, "DU/1997/685"⟩, ⟨1480, "DU/1997/754"⟩, ⟨1483, "DU/1992/341"⟩, ⟨1483, "DU/1994/472"⟩, ⟨1483, "DU/1997/503"⟩, ⟨1487, "DU/1993/50"⟩, ⟨1487, "DU/1993/599"⟩, ⟨1487, "DU/1994/670"⟩, ⟨1487, "DU/1995/231"⟩, ⟨1487, "DU/1996/640"⟩, ⟨1487, "DU/1997/722"⟩, ⟨1490, "DU/1993/600"⟩, ⟨1490, "DU/1994/509"⟩, ⟨1490, "DU/1995/794"⟩, ⟨1490, "DU/1996/774"⟩, ⟨1490, "DU/1997/780"⟩, ⟨1539, "DU/1956/92"⟩, ⟨1539, "DU/1975/56"⟩, ⟨1540, "DU/1958/398"⟩, ⟨1540, "DU/1962/166"⟩, ⟨1540, "DU/1971/250"⟩, ⟨1541, "DU/1993/486"⟩, ⟨1541, "DU/1996/357"⟩, ⟨1541, "DU/1980/111"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_926

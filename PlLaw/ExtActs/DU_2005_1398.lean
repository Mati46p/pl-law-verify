import PlLaw.Ext

/-! DU/2005/1398: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1398
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/110" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/255" => .obowiazujacy
  | "DU/1991/203" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/567" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1996/236" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/319" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/857" => .uchylony
  | "DU/2002/1802" => .obowiazujacy
  | "DU/2002/1955" => .obowiazujacy
  | "DU/2002/206" => .uchylony
  | "DU/2002/369" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/88" => .uchylony
  | "DU/2003/1116" => .uchylony
  | "DU/2003/1117" => .uchylony
  | "DU/2003/1323" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/2256" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/874" => .obowiazujacy
  | "DU/2004/1711" => .uchylony
  | "DU/2004/2128" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2005/1085" => .obowiazujacy
  | "DU/2005/1110" => .obowiazujacy
  | "DU/2005/1362" => .uchylony
  | "DU/2005/2" => .uchylony
  | "DU/2005/609" => .obowiazujacy
  | "DU/2005/68" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨48, "DU/1964/296"⟩, ⟨411, "DU/1964/296"⟩, ⟨466, "DU/1964/296"⟩, ⟨504, "DU/1974/141"⟩, ⟨505, "DU/1997/769"⟩, ⟨505, "DU/2000/1268"⟩, ⟨505, "DU/2003/1568"⟩, ⟨505, "DU/1984/97"⟩, ⟨506, "DU/2002/1802"⟩, ⟨506, "DU/2003/2256"⟩, ⟨506, "DU/2005/1085"⟩, ⟨507, "DU/1989/155"⟩, ⟨508, "DU/1990/255"⟩, ⟨509, "DU/1991/91"⟩, ⟨510, "DU/2004/2772"⟩, ⟨510, "DU/2005/1110"⟩, ⟨510, "DU/1991/464"⟩, ⟨512, "DU/1994/535"⟩, ⟨513, "DU/1994/567"⟩, ⟨513, "DU/1996/236"⟩, ⟨513, "DU/1997/32"⟩, ⟨513, "DU/2000/442"⟩, ⟨514, "DU/1994/600"⟩, ⟨515, "DU/2004/2703"⟩, ⟨515, "DU/2005/1110"⟩, ⟨516, "DU/1997/604"⟩, ⟨517, "DU/1997/776"⟩, ⟨520, "DU/1997/939"⟩, ⟨521, "DU/1997/938"⟩, ⟨522, "DU/1998/1016"⟩, ⟨523, "DU/2004/286"⟩, ⟨523, "DU/2001/508"⟩, ⟨524, "DU/2001/27"⟩, ⟨529, "DU/2001/1070"⟩, ⟨530, "DU/2001/1196"⟩, ⟨538, "DU/2002/1955"⟩, ⟨538, "DU/2003/874"⟩, ⟨538, "DU/2004/2135"⟩, ⟨538, "DU/2005/609"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨504, "DU/1998/94"⟩, ⟨505, "DU/1991/203"⟩, ⟨506, "DU/2002/206"⟩, ⟨506, "DU/1985/138"⟩, ⟨507, "DU/2000/319"⟩, ⟨509, "DU/2002/369"⟩, ⟨510, "DU/2004/2128"⟩, ⟨510, "DU/2005/1362"⟩, ⟨511, "DU/1994/96"⟩, ⟨515, "DU/2004/1711"⟩, ⟨515, "DU/1996/405"⟩, ⟨516, "DU/2001/857"⟩, ⟨520, "DU/2002/665"⟩, ⟨521, "DU/2005/2"⟩, ⟨523, "DU/2003/1117"⟩, ⟨523, "DU/2005/68"⟩, ⟨523, "DU/2005/1362"⟩, ⟨524, "DU/2003/1116"⟩, ⟨538, "DU/2002/88"⟩, ⟨538, "DU/2003/391"⟩, ⟨538, "DU/2003/1323"⟩, ⟨538, "DU/1967/110"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1398

import PlLaw.Ext

/-! DU/2001/18: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_18
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/6" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1986/70" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1990/173" => .obowiazujacy
  | "DU/1991/28" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1991/80" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/196" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/418" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/296" => .uchylony
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/751" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1997/885" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1279" => .uchylony
  | "DU/1999/139" => .uchylony
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1126" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/383" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨64, "DU/2000/958"⟩, ⟨64, "DU/2000/1193"⟩, ⟨220, "DU/1999/412"⟩, ⟨220, "DU/2000/136"⟩, ⟨220, "DU/2000/1268"⟩, ⟨221, "DU/2000/1268"⟩, ⟨221, "DU/1994/414"⟩, ⟨223, "DU/1996/496"⟩, ⟨223, "DU/1996/622"⟩, ⟨223, "DU/1997/770"⟩, ⟨223, "DU/1998/668"⟩, ⟨223, "DU/2000/136"⟩, ⟨223, "DU/2000/718"⟩, ⟨293, "DU/1991/31"⟩, ⟨293, "DU/1991/444"⟩, ⟨293, "DU/1992/86"⟩, ⟨293, "DU/1994/600"⟩, ⟨293, "DU/1996/409"⟩, ⟨293, "DU/1996/704"⟩, ⟨293, "DU/1997/24"⟩, ⟨293, "DU/1997/689"⟩, ⟨293, "DU/1997/770"⟩, ⟨293, "DU/1998/668"⟩, ⟨293, "DU/1998/1058"⟩, ⟨293, "DU/2000/983"⟩, ⟨293, "DU/2000/1041"⟩, ⟨293, "DU/2000/1315"⟩, ⟨359, "DU/1960/168"⟩, ⟨438, "DU/1984/24"⟩, ⟨438, "DU/1989/187"⟩, ⟨438, "DU/1990/173"⟩, ⟨438, "DU/1996/542"⟩, ⟨438, "DU/1997/554"⟩, ⟨438, "DU/1997/770"⟩, ⟨438, "DU/1999/999"⟩, ⟨504, "DU/1999/931"⟩, ⟨504, "DU/2000/1099"⟩, ⟨533, "DU/1964/296"⟩, ⟨537, "DU/1964/93"⟩, ⟨606, "DU/1996/561"⟩, ⟨606, "DU/1996/775"⟩, ⟨606, "DU/1997/184"⟩, ⟨606, "DU/1997/603"⟩, ⟨606, "DU/1997/673"⟩, ⟨606, "DU/1997/770"⟩, ⟨606, "DU/1997/926"⟩, ⟨606, "DU/1998/668"⟩, ⟨606, "DU/1999/400"⟩, ⟨606, "DU/2000/180"⟩, ⟨606, "DU/2000/306"⟩, ⟨606, "DU/2000/383"⟩, ⟨606, "DU/2000/703"⟩, ⟨606, "DU/2000/948"⟩, ⟨606, "DU/2000/1315"⟩, ⟨609, "DU/2000/703"⟩, ⟨609, "DU/2000/816"⟩, ⟨609, "DU/2000/1104"⟩, ⟨609, "DU/2000/1228"⟩, ⟨609, "DU/2000/1324"⟩, ⟨609, "DU/1991/350"⟩, ⟨636, "DU/1974/141"⟩, ⟨643, "DU/1968/122"⟩, ⟨648, "DU/1995/426"⟩, ⟨648, "DU/1996/189"⟩, ⟨648, "DU/1996/496"⟩, ⟨648, "DU/1996/703"⟩, ⟨648, "DU/1997/349"⟩, ⟨648, "DU/1997/770"⟩, ⟨648, "DU/1997/940"⟩, ⟨648, "DU/1998/756"⟩, ⟨648, "DU/2000/306"⟩, ⟨648, "DU/2000/948"⟩, ⟨648, "DU/2000/1037"⟩, ⟨648, "DU/2000/1193"⟩, ⟨649, "DU/1991/329"⟩, ⟨649, "DU/1991/444"⟩, ⟨649, "DU/1991/464"⟩, ⟨649, "DU/1993/82"⟩, ⟨649, "DU/1993/280"⟩, ⟨649, "DU/1994/3"⟩, ⟨649, "DU/1994/547"⟩, ⟨649, "DU/1995/791"⟩, ⟨649, "DU/1996/496"⟩, ⟨649, "DU/1996/561"⟩, ⟨649, "DU/1996/775"⟩, ⟨649, "DU/1997/272"⟩, ⟨649, "DU/1997/769"⟩, ⟨649, "DU/1997/777"⟩, ⟨649, "DU/2000/306"⟩, ⟨649, "DU/2000/948"⟩, ⟨649, "DU/1981/122"⟩, ⟨650, "DU/2000/136"⟩, ⟨650, "DU/2000/718"⟩, ⟨650, "DU/2000/816"⟩, ⟨650, "DU/2000/1158"⟩, ⟨650, "DU/2000/1314"⟩, ⟨650, "DU/1997/943"⟩, ⟨654, "DU/1987/180"⟩, ⟨654, "DU/1995/515"⟩, ⟨654, "DU/1996/110"⟩, ⟨654, "DU/1996/496"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨64, "DU/1999/1178"⟩, ⟨220, "DU/1999/139"⟩, ⟨220, "DU/1999/1279"⟩, ⟨220, "DU/2000/1157"⟩, ⟨220, "DU/1994/415"⟩, ⟨221, "DU/2000/1126"⟩, ⟨221, "DU/2000/1157"⟩, ⟨223, "DU/1994/196"⟩, ⟨223, "DU/1995/446"⟩, ⟨223, "DU/1997/296"⟩, ⟨223, "DU/1997/592"⟩, ⟨223, "DU/1997/885"⟩, ⟨223, "DU/1999/1178"⟩, ⟨223, "DU/2000/550"⟩, ⟨223, "DU/2000/1157"⟩, ⟨223, "DU/1980/6"⟩, ⟨293, "DU/1997/780"⟩, ⟨293, "DU/1998/983"⟩, ⟨438, "DU/1988/324"⟩, ⟨438, "DU/1991/442"⟩, ⟨504, "DU/1998/1063"⟩, ⟨606, "DU/1997/945"⟩, ⟨606, "DU/1999/1178"⟩, ⟨609, "DU/2000/176"⟩, ⟨609, "DU/2000/270"⟩, ⟨648, "DU/1991/512"⟩, ⟨648, "DU/1994/1"⟩, ⟨648, "DU/1996/43"⟩, ⟨648, "DU/1997/153"⟩, ⟨648, "DU/1997/751"⟩, ⟨649, "DU/1991/80"⟩, ⟨649, "DU/1994/368"⟩, ⟨649, "DU/1995/2"⟩, ⟨649, "DU/1995/474"⟩, ⟨649, "DU/1996/405"⟩, ⟨649, "DU/1997/675"⟩, ⟨650, "DU/1999/928"⟩, ⟨650, "DU/2000/489"⟩, ⟨650, "DU/2000/550"⟩, ⟨650, "DU/2000/852"⟩, ⟨654, "DU/1986/70"⟩, ⟨654, "DU/1991/28"⟩, ⟨654, "DU/1994/418"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_18

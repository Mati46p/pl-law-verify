import PlLaw.Ext

/-! DU/2001/1071: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1071
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/110" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/215" => .uchylony
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1991/93" => .uchylony
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/362" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/146" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1152" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/729" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1127" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1318" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/554" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/538" => .obowiazujacy
  | "DU/2001/635" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/953" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨106, "DU/1974/141"⟩, ⟨125, "DU/1974/141"⟩, ⟨135, "DU/1974/141"⟩, ⟨425, "DU/1964/296"⟩, ⟨425, "DU/1965/113"⟩, ⟨425, "DU/1975/234"⟩, ⟨425, "DU/1982/82"⟩, ⟨425, "DU/1982/210"⟩, ⟨425, "DU/1983/33"⟩, ⟨425, "DU/1985/86"⟩, ⟨425, "DU/1987/123"⟩, ⟨425, "DU/1990/198"⟩, ⟨425, "DU/1990/306"⟩, ⟨425, "DU/1990/318"⟩, ⟨425, "DU/1991/24"⟩, ⟨425, "DU/1991/92"⟩, ⟨425, "DU/1991/496"⟩, ⟨425, "DU/1993/53"⟩, ⟨425, "DU/1995/417"⟩, ⟨425, "DU/1996/110"⟩, ⟨425, "DU/1996/189"⟩, ⟨425, "DU/1996/350"⟩, ⟨425, "DU/1996/703"⟩, ⟨425, "DU/1997/270"⟩, ⟨425, "DU/1997/348"⟩, ⟨425, "DU/1997/471"⟩, ⟨425, "DU/1997/752"⟩, ⟨425, "DU/1997/769"⟩, ⟨425, "DU/1997/934"⟩, ⟨425, "DU/1997/940"⟩, ⟨425, "DU/1998/668"⟩, ⟨425, "DU/1998/757"⟩, ⟨425, "DU/1999/532"⟩, ⟨425, "DU/2000/269"⟩, ⟨425, "DU/2000/552"⟩, ⟨425, "DU/2000/665"⟩, ⟨425, "DU/2000/1037"⟩, ⟨425, "DU/2000/1314"⟩, ⟨425, "DU/2001/27"⟩, ⟨425, "DU/2001/508"⟩, ⟨425, "DU/2001/635"⟩, ⟨425, "DU/2001/1069"⟩, ⟨429, "DU/1996/189"⟩, ⟨429, "DU/1997/255"⟩, ⟨429, "DU/1997/678"⟩, ⟨429, "DU/2000/136"⟩, ⟨429, "DU/2000/554"⟩, ⟨429, "DU/2000/1268"⟩, ⟨429, "DU/2001/635"⟩, ⟨429, "DU/2001/1069"⟩, ⟨430, "DU/1982/214"⟩, ⟨431, "DU/1997/553"⟩, ⟨431, "DU/1997/840"⟩, ⟨431, "DU/1999/729"⟩, ⟨431, "DU/1999/931"⟩, ⟨431, "DU/2000/548"⟩, ⟨431, "DU/2000/1027"⟩, ⟨432, "DU/1997/555"⟩, ⟨432, "DU/1999/931"⟩, ⟨432, "DU/2000/580"⟩, ⟨432, "DU/2000/717"⟩, ⟨432, "DU/2000/1027"⟩, ⟨435, "DU/1997/557"⟩, ⟨435, "DU/1997/1083"⟩, ⟨435, "DU/1999/931"⟩, ⟨435, "DU/2000/701"⟩, ⟨435, "DU/2000/1268"⟩, ⟨435, "DU/2000/1318"⟩, ⟨454, "DU/1998/668"⟩, ⟨454, "DU/1998/717"⟩, ⟨454, "DU/1999/1152"⟩, ⟨454, "DU/2000/239"⟩, ⟨454, "DU/2000/1127"⟩, ⟨454, "DU/2000/1268"⟩, ⟨454, "DU/2001/301"⟩, ⟨454, "DU/2001/538"⟩, ⟨454, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨425, "DU/1974/157"⟩, ⟨425, "DU/1974/231"⟩, ⟨425, "DU/1984/241"⟩, ⟨425, "DU/1988/324"⟩, ⟨425, "DU/1989/21"⟩, ⟨425, "DU/1989/175"⟩, ⟨425, "DU/1990/88"⟩, ⟨425, "DU/1990/464"⟩, ⟨425, "DU/1994/509"⟩, ⟨425, "DU/1997/643"⟩, ⟨425, "DU/1997/882"⟩, ⟨425, "DU/1997/944"⟩, ⟨425, "DU/2000/852"⟩, ⟨425, "DU/2000/1191"⟩, ⟨425, "DU/2000/1319"⟩, ⟨429, "DU/1967/110"⟩, ⟨429, "DU/1982/215"⟩, ⟨429, "DU/1991/93"⟩, ⟨429, "DU/1994/362"⟩, ⟨429, "DU/1996/146"⟩, ⟨430, "DU/2001/953"⟩, ⟨431, "DU/2000/1216"⟩, ⟨432, "DU/2000/852"⟩, ⟨454, "DU/1998/94"⟩, ⟨454, "DU/2000/489"⟩, ⟨454, "DU/2001/84"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1071

import PlLaw.Ext

/-! DU/2002/1102: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1102
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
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
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/356" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1546" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/635" => .obowiazujacy
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/265" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/764" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1189"⟩, ⟨0, "DU/2001/1800"⟩, ⟨15, "DU/1964/296"⟩, ⟨15, "DU/1965/113"⟩, ⟨15, "DU/1975/234"⟩, ⟨15, "DU/1982/82"⟩, ⟨15, "DU/1982/210"⟩, ⟨15, "DU/1983/33"⟩, ⟨15, "DU/1985/86"⟩, ⟨15, "DU/1987/123"⟩, ⟨15, "DU/1990/198"⟩, ⟨15, "DU/1990/306"⟩, ⟨15, "DU/1990/318"⟩, ⟨15, "DU/1991/24"⟩, ⟨15, "DU/1991/92"⟩, ⟨15, "DU/1991/496"⟩, ⟨15, "DU/1993/53"⟩, ⟨15, "DU/1995/417"⟩, ⟨15, "DU/1996/110"⟩, ⟨15, "DU/1996/189"⟩, ⟨15, "DU/1996/350"⟩, ⟨15, "DU/1996/703"⟩, ⟨15, "DU/1997/270"⟩, ⟨15, "DU/1997/348"⟩, ⟨15, "DU/1997/471"⟩, ⟨15, "DU/1997/752"⟩, ⟨15, "DU/1997/769"⟩, ⟨15, "DU/1997/934"⟩, ⟨15, "DU/1997/940"⟩, ⟨15, "DU/1998/668"⟩, ⟨15, "DU/1998/757"⟩, ⟨15, "DU/1999/532"⟩, ⟨15, "DU/2000/269"⟩, ⟨15, "DU/2000/552"⟩, ⟨15, "DU/2000/665"⟩, ⟨15, "DU/2000/1037"⟩, ⟨15, "DU/2000/1314"⟩, ⟨15, "DU/2001/27"⟩, ⟨15, "DU/2001/508"⟩, ⟨15, "DU/2001/635"⟩, ⟨15, "DU/2001/1069"⟩, ⟨15, "DU/2001/1070"⟩, ⟨15, "DU/2001/1353"⟩, ⟨15, "DU/2001/1368"⟩, ⟨15, "DU/2001/1546"⟩, ⟨15, "DU/2002/253"⟩, ⟨15, "DU/2002/265"⟩, ⟨15, "DU/2002/676"⟩, ⟨15, "DU/2002/764"⟩, ⟨15, "DU/2002/1069"⟩, ⟨21, "DU/1993/211"⟩, ⟨21, "DU/1996/496"⟩, ⟨21, "DU/1997/554"⟩, ⟨21, "DU/1998/668"⟩, ⟨21, "DU/2000/356"⟩, ⟨21, "DU/2000/1027"⟩, ⟨21, "DU/2002/1068"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/1319"⟩, ⟨15, "DU/1974/157"⟩, ⟨15, "DU/1974/231"⟩, ⟨15, "DU/1984/241"⟩, ⟨15, "DU/1988/324"⟩, ⟨15, "DU/1989/21"⟩, ⟨15, "DU/1989/175"⟩, ⟨15, "DU/1990/88"⟩, ⟨15, "DU/1990/464"⟩, ⟨15, "DU/1994/509"⟩, ⟨15, "DU/1997/643"⟩, ⟨15, "DU/1997/882"⟩, ⟨15, "DU/1997/944"⟩, ⟨15, "DU/2000/852"⟩, ⟨15, "DU/2000/1191"⟩, ⟨15, "DU/2000/1319"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1102

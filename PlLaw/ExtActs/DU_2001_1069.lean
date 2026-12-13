import PlLaw.Ext

/-! DU/2001/1069: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1069
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/110" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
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
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/554" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/635" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨0, "DU/1965/113"⟩, ⟨0, "DU/1975/234"⟩, ⟨0, "DU/1982/82"⟩, ⟨0, "DU/1982/210"⟩, ⟨0, "DU/1983/33"⟩, ⟨0, "DU/1985/86"⟩, ⟨0, "DU/1987/123"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1990/306"⟩, ⟨0, "DU/1990/318"⟩, ⟨0, "DU/1991/24"⟩, ⟨0, "DU/1991/92"⟩, ⟨0, "DU/1991/496"⟩, ⟨0, "DU/1993/53"⟩, ⟨0, "DU/1995/417"⟩, ⟨0, "DU/1996/110"⟩, ⟨0, "DU/1996/189"⟩, ⟨0, "DU/1996/350"⟩, ⟨0, "DU/1996/703"⟩, ⟨0, "DU/1997/270"⟩, ⟨0, "DU/1997/348"⟩, ⟨0, "DU/1997/471"⟩, ⟨0, "DU/1997/752"⟩, ⟨0, "DU/1997/769"⟩, ⟨0, "DU/1997/934"⟩, ⟨0, "DU/1997/940"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/757"⟩, ⟨0, "DU/1999/532"⟩, ⟨0, "DU/2000/269"⟩, ⟨0, "DU/2000/552"⟩, ⟨0, "DU/2000/665"⟩, ⟨0, "DU/2000/1037"⟩, ⟨0, "DU/2000/1314"⟩, ⟨0, "DU/2001/27"⟩, ⟨0, "DU/2001/508"⟩, ⟨0, "DU/2001/635"⟩, ⟨7, "DU/1996/189"⟩, ⟨7, "DU/1997/255"⟩, ⟨7, "DU/1997/678"⟩, ⟨7, "DU/2000/136"⟩, ⟨7, "DU/2000/554"⟩, ⟨7, "DU/2000/1268"⟩, ⟨7, "DU/2001/635"⟩, ⟨8, "DU/1999/1255"⟩, ⟨8, "DU/2000/554"⟩, ⟨11, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1974/157"⟩, ⟨0, "DU/1974/231"⟩, ⟨0, "DU/1984/241"⟩, ⟨0, "DU/1988/324"⟩, ⟨0, "DU/1989/21"⟩, ⟨0, "DU/1989/175"⟩, ⟨0, "DU/1990/88"⟩, ⟨0, "DU/1990/464"⟩, ⟨0, "DU/1994/509"⟩, ⟨0, "DU/1997/643"⟩, ⟨0, "DU/1997/882"⟩, ⟨0, "DU/1997/944"⟩, ⟨0, "DU/2000/852"⟩, ⟨0, "DU/2000/1191"⟩, ⟨0, "DU/2000/1319"⟩, ⟨7, "DU/1967/110"⟩, ⟨7, "DU/1982/215"⟩, ⟨7, "DU/1991/93"⟩, ⟨7, "DU/1994/362"⟩, ⟨7, "DU/1996/146"⟩, ⟨8, "DU/1997/882"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1069

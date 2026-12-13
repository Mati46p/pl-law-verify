import PlLaw.Ext

/-! DU/2001/635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/110" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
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
  | "DU/1991/91" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1991/93" => .uchylony
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/362" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/146" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/532" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/551" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/554" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/147"⟩, ⟨0, "DU/1991/92"⟩, ⟨0, "DU/1991/496"⟩, ⟨0, "DU/1994/388"⟩, ⟨0, "DU/1996/499"⟩, ⟨0, "DU/1997/752"⟩, ⟨0, "DU/1997/926"⟩, ⟨0, "DU/1997/940"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/2001/459"⟩, ⟨22, "DU/1964/296"⟩, ⟨22, "DU/1965/113"⟩, ⟨22, "DU/1975/234"⟩, ⟨22, "DU/1982/82"⟩, ⟨22, "DU/1982/210"⟩, ⟨22, "DU/1983/33"⟩, ⟨22, "DU/1985/86"⟩, ⟨22, "DU/1987/123"⟩, ⟨22, "DU/1990/198"⟩, ⟨22, "DU/1990/306"⟩, ⟨22, "DU/1990/318"⟩, ⟨22, "DU/1991/24"⟩, ⟨22, "DU/1991/92"⟩, ⟨22, "DU/1991/496"⟩, ⟨22, "DU/1993/53"⟩, ⟨22, "DU/1995/417"⟩, ⟨22, "DU/1996/110"⟩, ⟨22, "DU/1996/189"⟩, ⟨22, "DU/1996/350"⟩, ⟨22, "DU/1996/703"⟩, ⟨22, "DU/1997/270"⟩, ⟨22, "DU/1997/348"⟩, ⟨22, "DU/1997/471"⟩, ⟨22, "DU/1997/752"⟩, ⟨22, "DU/1997/769"⟩, ⟨22, "DU/1997/934"⟩, ⟨22, "DU/1997/940"⟩, ⟨22, "DU/1998/668"⟩, ⟨22, "DU/1998/757"⟩, ⟨22, "DU/1999/532"⟩, ⟨22, "DU/2000/269"⟩, ⟨22, "DU/2000/552"⟩, ⟨22, "DU/2000/665"⟩, ⟨22, "DU/2000/1037"⟩, ⟨22, "DU/2000/1314"⟩, ⟨22, "DU/2001/27"⟩, ⟨22, "DU/2001/508"⟩, ⟨32, "DU/1996/189"⟩, ⟨32, "DU/1997/255"⟩, ⟨32, "DU/1997/678"⟩, ⟨32, "DU/2000/136"⟩, ⟨32, "DU/2000/554"⟩, ⟨32, "DU/2000/1268"⟩, ⟨38, "DU/1991/91"⟩, ⟨38, "DU/2000/551"⟩, ⟨38, "DU/2000/1037"⟩, ⟨38, "DU/2000/1268"⟩, ⟨45, "DU/1982/147"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/855"⟩, ⟨22, "DU/1974/157"⟩, ⟨22, "DU/1974/231"⟩, ⟨22, "DU/1984/241"⟩, ⟨22, "DU/1988/324"⟩, ⟨22, "DU/1989/21"⟩, ⟨22, "DU/1989/175"⟩, ⟨22, "DU/1990/88"⟩, ⟨22, "DU/1990/464"⟩, ⟨22, "DU/1994/509"⟩, ⟨22, "DU/1997/643"⟩, ⟨22, "DU/1997/882"⟩, ⟨22, "DU/1997/944"⟩, ⟨22, "DU/2000/852"⟩, ⟨22, "DU/2000/1191"⟩, ⟨22, "DU/2000/1319"⟩, ⟨32, "DU/1967/110"⟩, ⟨32, "DU/1982/215"⟩, ⟨32, "DU/1991/93"⟩, ⟨32, "DU/1994/362"⟩, ⟨32, "DU/1996/146"⟩, ⟨38, "DU/1997/153"⟩, ⟨38, "DU/1999/1178"⟩, ⟨38, "DU/2000/1216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_635

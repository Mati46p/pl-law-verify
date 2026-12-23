import PlLaw.Ext

/-! DU/2000/269: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_269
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
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/1084" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/407" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/402" => .uchylony
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/770"⟩, ⟨0, "DU/1998/668"⟩, ⟨9, "DU/1964/296"⟩, ⟨9, "DU/1965/113"⟩, ⟨9, "DU/1975/234"⟩, ⟨9, "DU/1982/82"⟩, ⟨9, "DU/1982/210"⟩, ⟨9, "DU/1983/33"⟩, ⟨9, "DU/1985/86"⟩, ⟨9, "DU/1987/123"⟩, ⟨9, "DU/1990/198"⟩, ⟨9, "DU/1990/306"⟩, ⟨9, "DU/1990/318"⟩, ⟨9, "DU/1991/24"⟩, ⟨9, "DU/1991/92"⟩, ⟨9, "DU/1991/496"⟩, ⟨9, "DU/1993/53"⟩, ⟨9, "DU/1995/417"⟩, ⟨9, "DU/1996/110"⟩, ⟨9, "DU/1996/189"⟩, ⟨9, "DU/1996/350"⟩, ⟨9, "DU/1996/703"⟩, ⟨9, "DU/1997/270"⟩, ⟨9, "DU/1997/348"⟩, ⟨9, "DU/1997/471"⟩, ⟨9, "DU/1997/752"⟩, ⟨9, "DU/1997/769"⟩, ⟨9, "DU/1997/934"⟩, ⟨9, "DU/1997/940"⟩, ⟨9, "DU/1998/668"⟩, ⟨9, "DU/1998/757"⟩, ⟨9, "DU/1999/532"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/117"⟩, ⟨0, "DU/1997/407"⟩, ⟨0, "DU/1997/1026"⟩, ⟨0, "DU/1997/1084"⟩, ⟨0, "DU/1998/1063"⟩, ⟨0, "DU/1999/402"⟩, ⟨0, "DU/1999/802"⟩, ⟨9, "DU/1974/157"⟩, ⟨9, "DU/1974/231"⟩, ⟨9, "DU/1984/241"⟩, ⟨9, "DU/1988/324"⟩, ⟨9, "DU/1989/21"⟩, ⟨9, "DU/1989/175"⟩, ⟨9, "DU/1990/88"⟩, ⟨9, "DU/1990/464"⟩, ⟨9, "DU/1994/509"⟩, ⟨9, "DU/1997/643"⟩, ⟨9, "DU/1997/882"⟩, ⟨9, "DU/1997/944"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_269

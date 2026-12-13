import PlLaw.Ext

/-! DU/1997/940: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_940
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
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
  | "DU/1991/512" => .uchylony
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/128" => .uchylony
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/703" => .uchylony
  | "DU/1994/711" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/641" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/119" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1996/496"⟩, ⟨32, "DU/1995/574"⟩, ⟨32, "DU/1997/554"⟩, ⟨159, "DU/1995/426"⟩, ⟨159, "DU/1996/189"⟩, ⟨159, "DU/1996/496"⟩, ⟨159, "DU/1996/703"⟩, ⟨159, "DU/1997/349"⟩, ⟨159, "DU/1997/770"⟩, ⟨164, "DU/1982/147"⟩, ⟨164, "DU/1991/92"⟩, ⟨164, "DU/1991/496"⟩, ⟨164, "DU/1994/388"⟩, ⟨164, "DU/1996/499"⟩, ⟨164, "DU/1997/752"⟩, ⟨164, "DU/1997/926"⟩, ⟨166, "DU/1964/296"⟩, ⟨166, "DU/1965/113"⟩, ⟨166, "DU/1975/234"⟩, ⟨166, "DU/1982/82"⟩, ⟨166, "DU/1982/210"⟩, ⟨166, "DU/1983/33"⟩, ⟨166, "DU/1985/86"⟩, ⟨166, "DU/1987/123"⟩, ⟨166, "DU/1990/198"⟩, ⟨166, "DU/1990/306"⟩, ⟨166, "DU/1990/318"⟩, ⟨166, "DU/1991/24"⟩, ⟨166, "DU/1991/92"⟩, ⟨166, "DU/1991/496"⟩, ⟨166, "DU/1993/53"⟩, ⟨166, "DU/1995/417"⟩, ⟨166, "DU/1996/110"⟩, ⟨166, "DU/1996/189"⟩, ⟨166, "DU/1996/350"⟩, ⟨166, "DU/1996/703"⟩, ⟨166, "DU/1997/270"⟩, ⟨166, "DU/1997/348"⟩, ⟨166, "DU/1997/471"⟩, ⟨166, "DU/1997/752"⟩, ⟨166, "DU/1997/769"⟩, ⟨166, "DU/1997/934"⟩, ⟨167, "DU/1995/654"⟩, ⟨167, "DU/1997/484"⟩, ⟨167, "DU/1997/554"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/1994/703"⟩, ⟨14, "DU/1995/641"⟩, ⟨14, "DU/1997/449"⟩, ⟨32, "DU/1995/420"⟩, ⟨32, "DU/1997/754"⟩, ⟨159, "DU/1991/512"⟩, ⟨159, "DU/1994/1"⟩, ⟨159, "DU/1996/43"⟩, ⟨159, "DU/1997/153"⟩, ⟨159, "DU/1997/751"⟩, ⟨165, "DU/1992/128"⟩, ⟨165, "DU/1994/711"⟩, ⟨166, "DU/1974/157"⟩, ⟨166, "DU/1974/231"⟩, ⟨166, "DU/1984/241"⟩, ⟨166, "DU/1988/324"⟩, ⟨166, "DU/1989/21"⟩, ⟨166, "DU/1989/175"⟩, ⟨166, "DU/1990/88"⟩, ⟨166, "DU/1990/464"⟩, ⟨166, "DU/1994/509"⟩, ⟨166, "DU/1997/643"⟩, ⟨166, "DU/1997/882"⟩, ⟨167, "DU/1995/18"⟩, ⟨167, "DU/1997/119"⟩, ⟨167, "DU/1997/538"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_940

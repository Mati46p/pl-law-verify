import PlLaw.Ext

/-! DU/1996/703: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_703
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1976/122" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/81" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1984/242" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/359" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/239" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/199" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/357" => .uchylony
  | "DU/1996/406" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/61" => .uchylony
  | "DU/1996/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1964/93"⟩, ⟨111, "DU/1964/296"⟩, ⟨143, "DU/1964/296"⟩, ⟨173, "DU/1964/296"⟩, ⟨175, "DU/1995/426"⟩, ⟨175, "DU/1996/189"⟩, ⟨175, "DU/1996/496"⟩, ⟨176, "DU/1964/93"⟩, ⟨176, "DU/1971/252"⟩, ⟨176, "DU/1982/81"⟩, ⟨176, "DU/1982/147"⟩, ⟨176, "DU/1982/210"⟩, ⟨176, "DU/1989/11"⟩, ⟨176, "DU/1990/198"⟩, ⟨176, "DU/1990/321"⟩, ⟨176, "DU/1991/464"⟩, ⟨176, "DU/1991/496"⟩, ⟨176, "DU/1993/78"⟩, ⟨176, "DU/1994/388"⟩, ⟨176, "DU/1995/417"⟩, ⟨176, "DU/1996/542"⟩, ⟨176, "DU/1996/646"⟩, ⟨177, "DU/1964/296"⟩, ⟨177, "DU/1965/113"⟩, ⟨177, "DU/1975/234"⟩, ⟨177, "DU/1982/82"⟩, ⟨177, "DU/1982/210"⟩, ⟨177, "DU/1983/33"⟩, ⟨177, "DU/1985/86"⟩, ⟨177, "DU/1987/123"⟩, ⟨177, "DU/1990/198"⟩, ⟨177, "DU/1990/306"⟩, ⟨177, "DU/1990/318"⟩, ⟨177, "DU/1991/24"⟩, ⟨177, "DU/1991/92"⟩, ⟨177, "DU/1991/496"⟩, ⟨177, "DU/1993/53"⟩, ⟨177, "DU/1995/417"⟩, ⟨177, "DU/1996/110"⟩, ⟨177, "DU/1996/189"⟩, ⟨177, "DU/1996/350"⟩, ⟨183, "DU/1993/29"⟩, ⟨183, "DU/1993/127"⟩, ⟨183, "DU/1993/646"⟩, ⟨183, "DU/1994/591"⟩, ⟨183, "DU/1995/654"⟩, ⟨183, "DU/1996/406"⟩, ⟨183, "DU/1996/496"⟩, ⟨189, "DU/1994/313"⟩, ⟨189, "DU/1994/591"⟩, ⟨189, "DU/1996/496"⟩, ⟨191, "DU/1964/93"⟩, ⟨196, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨175, "DU/1991/512"⟩, ⟨175, "DU/1994/1"⟩, ⟨175, "DU/1996/43"⟩, ⟨176, "DU/1976/122"⟩, ⟨176, "DU/1984/242"⟩, ⟨176, "DU/1985/99"⟩, ⟨176, "DU/1990/464"⟩, ⟨176, "DU/1994/96"⟩, ⟨176, "DU/1994/509"⟩, ⟨177, "DU/1974/157"⟩, ⟨177, "DU/1974/231"⟩, ⟨177, "DU/1984/241"⟩, ⟨177, "DU/1988/324"⟩, ⟨177, "DU/1989/21"⟩, ⟨177, "DU/1989/175"⟩, ⟨177, "DU/1990/88"⟩, ⟨177, "DU/1990/464"⟩, ⟨177, "DU/1994/509"⟩, ⟨183, "DU/1992/359"⟩, ⟨183, "DU/1994/369"⟩, ⟨183, "DU/1995/18"⟩, ⟨183, "DU/1996/61"⟩, ⟨183, "DU/1996/357"⟩, ⟨183, "DU/1989/21"⟩, ⟨189, "DU/1994/239"⟩, ⟨189, "DU/1996/199"⟩, ⟨189, "DU/1996/357"⟩, ⟨189, "DU/1991/155"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_703

import PlLaw.Ext

/-! DU/1997/752: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_752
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
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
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
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/367"⟩, ⟨0, "DU/1997/471"⟩, ⟨0, "DU/1997/604"⟩, ⟨0, "DU/1997/679"⟩, ⟨39, "DU/1964/296"⟩, ⟨39, "DU/1965/113"⟩, ⟨39, "DU/1975/234"⟩, ⟨39, "DU/1982/82"⟩, ⟨39, "DU/1982/210"⟩, ⟨39, "DU/1983/33"⟩, ⟨39, "DU/1985/86"⟩, ⟨39, "DU/1987/123"⟩, ⟨39, "DU/1990/198"⟩, ⟨39, "DU/1990/306"⟩, ⟨39, "DU/1990/318"⟩, ⟨39, "DU/1991/24"⟩, ⟨39, "DU/1991/92"⟩, ⟨39, "DU/1991/496"⟩, ⟨39, "DU/1993/53"⟩, ⟨39, "DU/1995/417"⟩, ⟨39, "DU/1996/110"⟩, ⟨39, "DU/1996/189"⟩, ⟨39, "DU/1996/350"⟩, ⟨39, "DU/1996/703"⟩, ⟨39, "DU/1997/270"⟩, ⟨39, "DU/1997/348"⟩, ⟨39, "DU/1997/471"⟩, ⟨43, "DU/1982/147"⟩, ⟨43, "DU/1991/92"⟩, ⟨43, "DU/1991/496"⟩, ⟨43, "DU/1994/388"⟩, ⟨43, "DU/1996/499"⟩, ⟨46, "DU/1996/367"⟩, ⟨46, "DU/1997/557"⟩, ⟨46, "DU/1997/604"⟩, ⟨46, "DU/1997/679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1994/25"⟩, ⟨0, "DU/1994/355"⟩, ⟨0, "DU/1994/421"⟩, ⟨0, "DU/1994/509"⟩, ⟨0, "DU/1995/163"⟩, ⟨0, "DU/1995/406"⟩, ⟨0, "DU/1985/137"⟩, ⟨39, "DU/1974/157"⟩, ⟨39, "DU/1974/231"⟩, ⟨39, "DU/1984/241"⟩, ⟨39, "DU/1988/324"⟩, ⟨39, "DU/1989/21"⟩, ⟨39, "DU/1989/175"⟩, ⟨39, "DU/1990/88"⟩, ⟨39, "DU/1990/464"⟩, ⟨39, "DU/1994/509"⟩, ⟨39, "DU/1997/643"⟩, ⟨46, "DU/1994/70"⟩, ⟨46, "DU/1994/509"⟩, ⟨46, "DU/1995/163"⟩, ⟨46, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_752

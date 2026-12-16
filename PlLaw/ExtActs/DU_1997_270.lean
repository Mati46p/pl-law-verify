import PlLaw.Ext

/-! DU/1997/270: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_270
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨0, "DU/1965/113"⟩, ⟨0, "DU/1975/234"⟩, ⟨0, "DU/1982/82"⟩, ⟨0, "DU/1982/210"⟩, ⟨0, "DU/1983/33"⟩, ⟨0, "DU/1985/86"⟩, ⟨0, "DU/1987/123"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1990/306"⟩, ⟨0, "DU/1990/318"⟩, ⟨0, "DU/1991/24"⟩, ⟨0, "DU/1991/92"⟩, ⟨0, "DU/1991/496"⟩, ⟨0, "DU/1993/53"⟩, ⟨0, "DU/1995/417"⟩, ⟨0, "DU/1996/110"⟩, ⟨0, "DU/1996/189"⟩, ⟨0, "DU/1996/350"⟩, ⟨0, "DU/1996/703"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1974/157"⟩, ⟨0, "DU/1974/231"⟩, ⟨0, "DU/1984/241"⟩, ⟨0, "DU/1988/324"⟩, ⟨0, "DU/1989/21"⟩, ⟨0, "DU/1989/175"⟩, ⟨0, "DU/1990/88"⟩, ⟨0, "DU/1990/464"⟩, ⟨0, "DU/1994/509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_270

import PlLaw.Ext

/-! DU/1998/757: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_757
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/254" => .uchylony
  | "DU/1963/328" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1984/34" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1986/180" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/643" => .uchylony
  | "DU/1997/739" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/375" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨0, "DU/1975/234"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1995/417"⟩, ⟨17, "DU/1964/296"⟩, ⟨17, "DU/1965/113"⟩, ⟨17, "DU/1975/234"⟩, ⟨17, "DU/1982/82"⟩, ⟨17, "DU/1982/210"⟩, ⟨17, "DU/1983/33"⟩, ⟨17, "DU/1985/86"⟩, ⟨17, "DU/1987/123"⟩, ⟨17, "DU/1990/198"⟩, ⟨17, "DU/1990/306"⟩, ⟨17, "DU/1990/318"⟩, ⟨17, "DU/1991/24"⟩, ⟨17, "DU/1991/92"⟩, ⟨17, "DU/1991/496"⟩, ⟨17, "DU/1993/53"⟩, ⟨17, "DU/1995/417"⟩, ⟨17, "DU/1996/110"⟩, ⟨17, "DU/1996/189"⟩, ⟨17, "DU/1996/350"⟩, ⟨17, "DU/1996/703"⟩, ⟨17, "DU/1997/270"⟩, ⟨17, "DU/1997/348"⟩, ⟨17, "DU/1997/471"⟩, ⟨17, "DU/1997/752"⟩, ⟨17, "DU/1997/769"⟩, ⟨17, "DU/1997/934"⟩, ⟨17, "DU/1997/940"⟩, ⟨17, "DU/1998/668"⟩, ⟨20, "DU/1988/132"⟩, ⟨20, "DU/1989/154"⟩, ⟨20, "DU/1990/198"⟩, ⟨20, "DU/1995/417"⟩, ⟨37, "DU/1990/198"⟩, ⟨37, "DU/1998/668"⟩, ⟨38, "DU/1989/154"⟩, ⟨38, "DU/1990/321"⟩, ⟨38, "DU/1991/425"⟩, ⟨38, "DU/1991/459"⟩, ⟨38, "DU/1993/34"⟩, ⟨38, "DU/1994/3"⟩, ⟨38, "DU/1997/943"⟩, ⟨38, "DU/1998/375"⟩, ⟨38, "DU/1998/668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1986/180"⟩, ⟨17, "DU/1974/157"⟩, ⟨17, "DU/1974/231"⟩, ⟨17, "DU/1984/241"⟩, ⟨17, "DU/1988/324"⟩, ⟨17, "DU/1989/21"⟩, ⟨17, "DU/1989/175"⟩, ⟨17, "DU/1990/88"⟩, ⟨17, "DU/1990/464"⟩, ⟨17, "DU/1994/509"⟩, ⟨17, "DU/1997/643"⟩, ⟨17, "DU/1997/882"⟩, ⟨17, "DU/1997/944"⟩, ⟨20, "DU/1986/180"⟩, ⟨36, "DU/1984/34"⟩, ⟨36, "DU/1997/739"⟩, ⟨37, "DU/1963/328"⟩, ⟨37, "DU/1956/254"⟩, ⟨38, "DU/1990/297"⟩, ⟨38, "DU/1990/504"⟩, ⟨38, "DU/1997/153"⟩, ⟨38, "DU/1997/590"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_757

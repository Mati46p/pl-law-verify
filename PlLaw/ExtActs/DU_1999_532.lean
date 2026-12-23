import PlLaw.Ext

/-! DU/1999/532: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_532
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1965/290" => .uchylony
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
  | "DU/1984/34" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1986/180" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/646" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/1040" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/739" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/758" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨0, "DU/1975/234"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1995/417"⟩, ⟨0, "DU/1998/757"⟩, ⟨8, "DU/1964/93"⟩, ⟨8, "DU/1971/252"⟩, ⟨8, "DU/1982/81"⟩, ⟨8, "DU/1982/147"⟩, ⟨8, "DU/1982/210"⟩, ⟨8, "DU/1989/11"⟩, ⟨8, "DU/1990/198"⟩, ⟨8, "DU/1990/321"⟩, ⟨8, "DU/1991/464"⟩, ⟨8, "DU/1991/496"⟩, ⟨8, "DU/1993/78"⟩, ⟨8, "DU/1994/388"⟩, ⟨8, "DU/1995/417"⟩, ⟨8, "DU/1996/542"⟩, ⟨8, "DU/1996/646"⟩, ⟨8, "DU/1996/703"⟩, ⟨8, "DU/1997/272"⟩, ⟨8, "DU/1997/741"⟩, ⟨8, "DU/1997/1040"⟩, ⟨8, "DU/1998/668"⟩, ⟨8, "DU/1998/758"⟩, ⟨11, "DU/1964/296"⟩, ⟨11, "DU/1965/113"⟩, ⟨11, "DU/1975/234"⟩, ⟨11, "DU/1982/82"⟩, ⟨11, "DU/1982/210"⟩, ⟨11, "DU/1983/33"⟩, ⟨11, "DU/1985/86"⟩, ⟨11, "DU/1987/123"⟩, ⟨11, "DU/1990/198"⟩, ⟨11, "DU/1990/306"⟩, ⟨11, "DU/1990/318"⟩, ⟨11, "DU/1991/24"⟩, ⟨11, "DU/1991/92"⟩, ⟨11, "DU/1991/496"⟩, ⟨11, "DU/1993/53"⟩, ⟨11, "DU/1995/417"⟩, ⟨11, "DU/1996/110"⟩, ⟨11, "DU/1996/189"⟩, ⟨11, "DU/1996/350"⟩, ⟨11, "DU/1996/703"⟩, ⟨11, "DU/1997/270"⟩, ⟨11, "DU/1997/348"⟩, ⟨11, "DU/1997/471"⟩, ⟨11, "DU/1997/752"⟩, ⟨11, "DU/1997/769"⟩, ⟨11, "DU/1997/934"⟩, ⟨11, "DU/1997/940"⟩, ⟨11, "DU/1998/668"⟩, ⟨11, "DU/1998/757"⟩, ⟨21, "DU/1995/417"⟩, ⟨22, "DU/1998/757"⟩, ⟨25, "DU/1988/132"⟩, ⟨25, "DU/1989/154"⟩, ⟨25, "DU/1990/198"⟩, ⟨25, "DU/1995/417"⟩, ⟨25, "DU/1998/757"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1986/180"⟩, ⟨8, "DU/1976/122"⟩, ⟨8, "DU/1984/242"⟩, ⟨8, "DU/1985/99"⟩, ⟨8, "DU/1990/464"⟩, ⟨8, "DU/1994/96"⟩, ⟨8, "DU/1994/509"⟩, ⟨8, "DU/1997/751"⟩, ⟨11, "DU/1974/157"⟩, ⟨11, "DU/1974/231"⟩, ⟨11, "DU/1984/241"⟩, ⟨11, "DU/1988/324"⟩, ⟨11, "DU/1989/21"⟩, ⟨11, "DU/1989/175"⟩, ⟨11, "DU/1990/88"⟩, ⟨11, "DU/1990/464"⟩, ⟨11, "DU/1994/509"⟩, ⟨11, "DU/1997/643"⟩, ⟨11, "DU/1997/882"⟩, ⟨11, "DU/1997/944"⟩, ⟨21, "DU/1965/290"⟩, ⟨22, "DU/1984/34"⟩, ⟨22, "DU/1997/739"⟩, ⟨25, "DU/1986/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_532

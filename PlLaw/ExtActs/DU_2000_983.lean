import PlLaw.Ext

/-! DU/2000/983: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_983
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1976/122" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/81" => .obowiazujacy
  | "DU/1984/242" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/195" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/473" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/646" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1997/1040" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/758" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/1999/532" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/547" => .uchylony
  | "DU/2000/855" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨106, "DU/1964/93"⟩, ⟨106, "DU/1971/252"⟩, ⟨106, "DU/1982/81"⟩, ⟨106, "DU/1982/147"⟩, ⟨106, "DU/1982/210"⟩, ⟨106, "DU/1989/11"⟩, ⟨106, "DU/1990/198"⟩, ⟨106, "DU/1990/321"⟩, ⟨106, "DU/1991/464"⟩, ⟨106, "DU/1991/496"⟩, ⟨106, "DU/1993/78"⟩, ⟨106, "DU/1994/388"⟩, ⟨106, "DU/1995/417"⟩, ⟨106, "DU/1996/542"⟩, ⟨106, "DU/1996/646"⟩, ⟨106, "DU/1996/703"⟩, ⟨106, "DU/1997/272"⟩, ⟨106, "DU/1997/741"⟩, ⟨106, "DU/1997/1040"⟩, ⟨106, "DU/1998/668"⟩, ⟨106, "DU/1998/758"⟩, ⟨106, "DU/1999/532"⟩, ⟨107, "DU/1989/195"⟩, ⟨107, "DU/1992/368"⟩, ⟨107, "DU/1996/189"⟩, ⟨107, "DU/1997/769"⟩, ⟨107, "DU/1997/934"⟩, ⟨110, "DU/1991/31"⟩, ⟨110, "DU/1991/444"⟩, ⟨110, "DU/1992/86"⟩, ⟨110, "DU/1994/600"⟩, ⟨110, "DU/1996/409"⟩, ⟨110, "DU/1996/704"⟩, ⟨110, "DU/1997/24"⟩, ⟨110, "DU/1997/689"⟩, ⟨110, "DU/1997/770"⟩, ⟨110, "DU/1998/668"⟩, ⟨110, "DU/1998/1058"⟩, ⟨111, "DU/1994/473"⟩, ⟨111, "DU/1997/255"⟩, ⟨111, "DU/1997/484"⟩, ⟨111, "DU/1997/943"⟩, ⟨111, "DU/1998/668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨106, "DU/1976/122"⟩, ⟨106, "DU/1984/242"⟩, ⟨106, "DU/1985/99"⟩, ⟨106, "DU/1990/464"⟩, ⟨106, "DU/1994/96"⟩, ⟨106, "DU/1994/509"⟩, ⟨106, "DU/1997/751"⟩, ⟨106, "DU/2000/271"⟩, ⟨106, "DU/2000/855"⟩, ⟨110, "DU/1997/780"⟩, ⟨110, "DU/1998/983"⟩, ⟨111, "DU/1994/2"⟩, ⟨111, "DU/1994/369"⟩, ⟨111, "DU/2000/547"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_983

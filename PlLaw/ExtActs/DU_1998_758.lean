import PlLaw.Ext

/-! DU/1998/758: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_758
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1976/122" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/81" => .obowiazujacy
  | "DU/1984/242" => .uchylony
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/575" => .uchylony
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/646" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/1040" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/942" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨0, "DU/1971/252"⟩, ⟨0, "DU/1982/81"⟩, ⟨0, "DU/1982/147"⟩, ⟨0, "DU/1982/210"⟩, ⟨0, "DU/1989/11"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1990/321"⟩, ⟨0, "DU/1991/464"⟩, ⟨0, "DU/1991/496"⟩, ⟨0, "DU/1993/78"⟩, ⟨0, "DU/1994/388"⟩, ⟨0, "DU/1995/417"⟩, ⟨0, "DU/1996/542"⟩, ⟨0, "DU/1996/646"⟩, ⟨0, "DU/1996/703"⟩, ⟨0, "DU/1997/272"⟩, ⟨0, "DU/1997/741"⟩, ⟨0, "DU/1997/1040"⟩, ⟨0, "DU/1998/668"⟩, ⟨4, "DU/1997/629"⟩, ⟨4, "DU/1998/668"⟩, ⟨4, "DU/1984/272"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1976/122"⟩, ⟨0, "DU/1984/242"⟩, ⟨0, "DU/1985/99"⟩, ⟨0, "DU/1990/464"⟩, ⟨0, "DU/1994/96"⟩, ⟨0, "DU/1994/509"⟩, ⟨0, "DU/1997/751"⟩, ⟨4, "DU/1995/575"⟩, ⟨4, "DU/1997/117"⟩, ⟨4, "DU/1997/591"⟩, ⟨4, "DU/1997/942"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_758

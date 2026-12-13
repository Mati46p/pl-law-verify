import PlLaw.Ext

/-! DU/1997/557: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_557
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1969/98" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/289" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1988/135" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/85" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/475" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/367" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨106, "DU/1964/296"⟩, ⟨108, "DU/1964/296"⟩, ⟨446, "DU/1974/141"⟩, ⟨704, "DU/1964/93"⟩, ⟨713, "DU/1964/296"⟩, ⟨900, "DU/1975/234"⟩, ⟨900, "DU/1982/125"⟩, ⟨900, "DU/1985/100"⟩, ⟨900, "DU/1988/135"⟩, ⟨900, "DU/1990/198"⟩, ⟨900, "DU/1990/206"⟩, ⟨900, "DU/1995/475"⟩, ⟨902, "DU/1996/367"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨900, "DU/1969/98"⟩, ⟨900, "DU/1982/289"⟩, ⟨900, "DU/1985/138"⟩, ⟨900, "DU/1990/85"⟩, ⟨900, "DU/1996/283"⟩, ⟨902, "DU/1994/70"⟩, ⟨902, "DU/1994/509"⟩, ⟨902, "DU/1995/163"⟩, ⟨902, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_557

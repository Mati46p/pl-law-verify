import PlLaw.Ext

/-! DU/1997/782: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_782
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1989/435" => .uchylony
  | "DU/1990/306" => .obowiazujacy
  | "DU/1993/213" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/48" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1996/347" => .uchylony
  | "DU/1996/367" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/367"⟩, ⟨0, "DU/1997/471"⟩, ⟨0, "DU/1997/604"⟩, ⟨0, "DU/1997/679"⟩, ⟨0, "DU/1997/769"⟩, ⟨9, "DU/1996/367"⟩, ⟨9, "DU/1997/471"⟩, ⟨9, "DU/1997/604"⟩, ⟨9, "DU/1997/679"⟩, ⟨15, "DU/1996/367"⟩, ⟨15, "DU/1997/557"⟩, ⟨15, "DU/1997/604"⟩, ⟨15, "DU/1997/679"⟩, ⟨15, "DU/1997/752"⟩, ⟨24, "DU/1990/306"⟩, ⟨24, "DU/1993/213"⟩, ⟨24, "DU/1997/753"⟩, ⟨25, "DU/1997/471"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1994/25"⟩, ⟨0, "DU/1994/355"⟩, ⟨0, "DU/1994/421"⟩, ⟨0, "DU/1994/509"⟩, ⟨0, "DU/1995/163"⟩, ⟨0, "DU/1995/406"⟩, ⟨0, "DU/1997/751"⟩, ⟨0, "DU/1985/137"⟩, ⟨9, "DU/1994/48"⟩, ⟨9, "DU/1995/163"⟩, ⟨9, "DU/1984/241"⟩, ⟨15, "DU/1994/70"⟩, ⟨15, "DU/1994/509"⟩, ⟨15, "DU/1995/163"⟩, ⟨15, "DU/1985/138"⟩, ⟨24, "DU/1989/435"⟩, ⟨24, "DU/1996/347"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_782

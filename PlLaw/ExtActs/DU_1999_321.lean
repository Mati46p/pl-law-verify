import PlLaw.Ext

/-! DU/1999/321: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_321
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/84" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1993/172" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1123" => .uchylony
  | "DU/1998/607" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨51, "DU/1996/367"⟩, ⟨51, "DU/1997/557"⟩, ⟨51, "DU/1997/604"⟩, ⟨51, "DU/1997/679"⟩, ⟨51, "DU/1997/752"⟩, ⟨51, "DU/1997/782"⟩, ⟨51, "DU/1998/607"⟩, ⟨51, "DU/1998/1016"⟩, ⟨54, "DU/1974/141"⟩, ⟨60, "DU/1996/350"⟩, ⟨60, "DU/1982/84"⟩, ⟨72, "DU/1996/350"⟩, ⟨72, "DU/1982/84"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨51, "DU/1994/70"⟩, ⟨51, "DU/1994/509"⟩, ⟨51, "DU/1995/163"⟩, ⟨51, "DU/1997/944"⟩, ⟨51, "DU/1998/1123"⟩, ⟨51, "DU/1985/138"⟩, ⟨60, "DU/1993/172"⟩, ⟨72, "DU/1993/172"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_321

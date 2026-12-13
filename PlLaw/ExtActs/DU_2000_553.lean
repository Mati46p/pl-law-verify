import PlLaw.Ext

/-! DU/2000/553: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_553
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1996/367" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1123" => .uchylony
  | "DU/1998/607" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/367"⟩, ⟨0, "DU/1997/557"⟩, ⟨0, "DU/1997/604"⟩, ⟨0, "DU/1997/679"⟩, ⟨0, "DU/1997/752"⟩, ⟨0, "DU/1997/782"⟩, ⟨0, "DU/1998/607"⟩, ⟨0, "DU/1998/1016"⟩, ⟨0, "DU/1999/636"⟩, ⟨0, "DU/1999/853"⟩, ⟨0, "DU/1999/1255"⟩, ⟨33, "DU/1997/1083"⟩, ⟨34, "DU/1998/1016"⟩, ⟨34, "DU/1999/360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1994/70"⟩, ⟨0, "DU/1994/509"⟩, ⟨0, "DU/1995/163"⟩, ⟨0, "DU/1997/944"⟩, ⟨0, "DU/1998/1123"⟩, ⟨0, "DU/1985/138"⟩, ⟨33, "DU/1997/944"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_553

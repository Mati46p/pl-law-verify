import PlLaw.Ext

/-! DU/2001/1787: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1787
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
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
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/2000/553" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨20, "DU/1996/367"⟩, ⟨20, "DU/1997/557"⟩, ⟨20, "DU/1997/604"⟩, ⟨20, "DU/1997/679"⟩, ⟨20, "DU/1997/752"⟩, ⟨20, "DU/1997/782"⟩, ⟨20, "DU/1998/607"⟩, ⟨20, "DU/1998/1016"⟩, ⟨20, "DU/1999/636"⟩, ⟨20, "DU/1999/853"⟩, ⟨20, "DU/1999/1255"⟩, ⟨20, "DU/2000/553"⟩, ⟨20, "DU/2001/1070"⟩, ⟨20, "DU/2001/1189"⟩, ⟨21, "DU/2001/1071"⟩, ⟨25, "DU/2001/1070"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/1994/70"⟩, ⟨20, "DU/1994/509"⟩, ⟨20, "DU/1995/163"⟩, ⟨20, "DU/1997/944"⟩, ⟨20, "DU/1998/1123"⟩, ⟨20, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1787

import PlLaw.Ext

/-! DU/1998/631: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_631
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/123" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/246" => .uchylony
  | "DU/1994/224" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1998/176" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1998/578"⟩, ⟨7, "DU/1998/576"⟩, ⟨16, "DU/1996/261"⟩, ⟨16, "DU/1996/496"⟩, ⟨16, "DU/1996/622"⟩, ⟨16, "DU/1997/43"⟩, ⟨16, "DU/1997/679"⟩, ⟨16, "DU/1997/686"⟩, ⟨16, "DU/1997/734"⟩, ⟨16, "DU/1997/775"⟩, ⟨16, "DU/1990/95"⟩, ⟨19, "DU/1997/604"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/1998/577"⟩, ⟨14, "DU/1998/176"⟩, ⟨14, "DU/1990/123"⟩, ⟨16, "DU/1996/74"⟩, ⟨19, "DU/1994/224"⟩, ⟨19, "DU/1997/443"⟩, ⟨19, "DU/1991/246"⟩, ⟨20, "DU/1998/176"⟩, ⟨20, "DU/1990/123"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_631

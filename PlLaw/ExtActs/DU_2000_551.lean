import PlLaw.Ext

/-! DU/2000/551: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_551
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/137" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1996/367" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1998/1064" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/607" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/180" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/91"⟩, ⟨26, "DU/1996/367"⟩, ⟨26, "DU/1997/471"⟩, ⟨26, "DU/1997/604"⟩, ⟨26, "DU/1997/679"⟩, ⟨26, "DU/1997/752"⟩, ⟨26, "DU/1997/753"⟩, ⟨26, "DU/1997/769"⟩, ⟨26, "DU/1997/782"⟩, ⟨26, "DU/1998/607"⟩, ⟨26, "DU/1998/1118"⟩, ⟨26, "DU/1999/180"⟩, ⟨26, "DU/1999/636"⟩, ⟨26, "DU/1999/853"⟩, ⟨26, "DU/1999/931"⟩, ⟨26, "DU/1999/1255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/153"⟩, ⟨0, "DU/1999/1178"⟩, ⟨26, "DU/1994/25"⟩, ⟨26, "DU/1994/355"⟩, ⟨26, "DU/1994/421"⟩, ⟨26, "DU/1994/509"⟩, ⟨26, "DU/1995/163"⟩, ⟨26, "DU/1995/406"⟩, ⟨26, "DU/1997/751"⟩, ⟨26, "DU/1997/882"⟩, ⟨26, "DU/1998/1064"⟩, ⟨26, "DU/1985/137"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_551

import PlLaw.Ext

/-! DU/2004/2619: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2619
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2003/1956" => .obowiazujacy
  | "DU/2003/1958" => .obowiazujacy
  | "DU/2003/2201" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1203" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2533" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/894" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨62, "DU/1998/930"⟩, ⟨81, "DU/2003/1956"⟩, ⟨81, "DU/2003/2201"⟩, ⟨85, "DU/2003/1958"⟩, ⟨86, "DU/2004/894"⟩, ⟨86, "DU/2004/2533"⟩, ⟨94, "DU/2003/873"⟩, ⟨94, "DU/2004/593"⟩, ⟨94, "DU/2004/1203"⟩, ⟨94, "DU/2004/2135"⟩, ⟨102, "DU/2003/873"⟩, ⟨113, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/176"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2619

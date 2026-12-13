import PlLaw.Ext

/-! DU/2007/849: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_849
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1943" => .uchylony
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2006/790" => .obowiazujacy
  | "DU/2007/560" => .obowiazujacy
  | "DU/2007/89" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1964/296"⟩, ⟨6, "DU/1997/555"⟩, ⟨31, "DU/1964/296"⟩, ⟨100, "DU/1964/296"⟩, ⟨102, "DU/2006/790"⟩, ⟨102, "DU/2006/1410"⟩, ⟨102, "DU/2006/1600"⟩, ⟨102, "DU/1997/152"⟩, ⟨105, "DU/1997/555"⟩, ⟨111, "DU/1997/557"⟩, ⟨112, "DU/2005/1398"⟩, ⟨112, "DU/2006/876"⟩, ⟨112, "DU/2007/123"⟩, ⟨112, "DU/2007/560"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨101, "DU/2007/89"⟩, ⟨101, "DU/1991/408"⟩, ⟨102, "DU/2005/1943"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_849

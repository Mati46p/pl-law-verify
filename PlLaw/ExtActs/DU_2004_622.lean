import PlLaw.Ext

/-! DU/2004/622: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_622
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1965/232" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/98" => .obowiazujacy
  | "DU/1985/245" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2003/1611" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/623" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨95, "DU/1964/296"⟩, ⟨108, "DU/1966/151"⟩, ⟨144, "DU/1965/232"⟩, ⟨144, "DU/1982/98"⟩, ⟨144, "DU/1985/245"⟩, ⟨194, "DU/1997/926"⟩, ⟨221, "DU/1997/926"⟩, ⟨253, "DU/1997/926"⟩, ⟨256, "DU/1997/926"⟩, ⟨257, "DU/1997/926"⟩, ⟨258, "DU/1997/926"⟩, ⟨342, "DU/2003/1611"⟩, ⟨342, "DU/2004/386"⟩, ⟨378, "DU/1997/926"⟩, ⟨380, "DU/2004/623"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/1997/117"⟩, ⟨11, "DU/1997/117"⟩, ⟨14, "DU/1997/117"⟩, ⟨16, "DU/1999/802"⟩, ⟨19, "DU/1997/117"⟩, ⟨44, "DU/1997/117"⟩, ⟨85, "DU/1997/117"⟩, ⟨108, "DU/2002/968"⟩, ⟨134, "DU/1997/117"⟩, ⟨159, "DU/1997/117"⟩, ⟨161, "DU/1997/117"⟩, ⟨167, "DU/1997/117"⟩, ⟨173, "DU/1997/117"⟩, ⟨186, "DU/1997/117"⟩, ⟨205, "DU/1997/117"⟩, ⟨208, "DU/1997/117"⟩, ⟨242, "DU/1997/117"⟩, ⟨259, "DU/1997/117"⟩, ⟨263, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_622

import PlLaw.Ext

/-! DU/2015/1925: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1925
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2004/593"⟩, ⟨9, "DU/1994/414"⟩, ⟨12, "DU/1997/939"⟩, ⟨13, "DU/1994/388"⟩, ⟨31, "DU/2004/593"⟩, ⟨32, "DU/2004/593"⟩, ⟨33, "DU/1974/141"⟩, ⟨75, "DU/2004/2135"⟩, ⟨75, "DU/1964/93"⟩, ⟨155, "DU/2009/1240"⟩, ⟨195, "DU/1997/939"⟩, ⟨196, "DU/1997/939"⟩, ⟨197, "DU/1997/939"⟩, ⟨198, "DU/2016/996"⟩, ⟨200, "DU/2012/855"⟩, ⟨201, "DU/2012/855"⟩, ⟨202, "DU/2016/996"⟩, ⟨219, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1925

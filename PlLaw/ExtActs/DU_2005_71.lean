import PlLaw.Ext

/-! DU/2005/71: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_71
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/1997/590" => .uchylony
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/636"⟩, ⟨23, "DU/1974/141"⟩, ⟨26, "DU/1982/19"⟩, ⟨27, "DU/1982/214"⟩, ⟨30, "DU/1995/59"⟩, ⟨33, "DU/1998/1125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/1990/124"⟩, ⟨29, "DU/1990/385"⟩, ⟨31, "DU/1997/469"⟩, ⟨32, "DU/1997/590"⟩, ⟨34, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_71

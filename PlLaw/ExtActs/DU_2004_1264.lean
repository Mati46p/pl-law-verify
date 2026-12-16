import PlLaw.Ext

/-! DU/2004/1264: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1264
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/2074" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨14, "DU/1974/141"⟩, ⟨70, "DU/1964/296"⟩, ⟨79, "DU/1974/117"⟩, ⟨80, "DU/1994/36"⟩, ⟨84, "DU/1994/214"⟩, ⟨85, "DU/1994/537"⟩, ⟨86, "DU/1997/602"⟩, ⟨87, "DU/1997/939"⟩, ⟨88, "DU/1998/887"⟩, ⟨153, "DU/1999/636"⟩, ⟨169, "DU/2002/1673"⟩, ⟨192, "DU/2002/1674"⟩, ⟨193, "DU/2002/2074"⟩, ⟨201, "DU/2003/535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨81, "DU/1994/1"⟩, ⟨152, "DU/1998/1014"⟩, ⟨168, "DU/1999/802"⟩, ⟨196, "DU/2003/391"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1264

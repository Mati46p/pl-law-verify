import PlLaw.Ext

/-! DU/1999/778: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_778
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1995/60" => .obowiazujacy
  | "DU/1996/145" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/577" => .uchylony
  | "DU/1999/483" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨50, "DU/1982/214"⟩, ⟨51, "DU/1985/49"⟩, ⟨59, "DU/1991/131"⟩, ⟨84, "DU/1995/60"⟩, ⟨110, "DU/1996/492"⟩, ⟨141, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨72, "DU/1991/452"⟩, ⟨85, "DU/1996/145"⟩, ⟨122, "DU/1998/577"⟩, ⟨123, "DU/1998/1014"⟩, ⟨128, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_778

import PlLaw.Ext

/-! DU/2003/844: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_844
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/2006/550" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/1991/234"⟩, ⟨21, "DU/2025/1661"⟩, ⟨29, "DU/1974/141"⟩, ⟨30, "DU/1974/141"⟩, ⟨31, "DU/1974/141"⟩, ⟨32, "DU/1974/141"⟩, ⟨44, "DU/2006/550"⟩, ⟨45, "DU/1974/141"⟩, ⟨51, "DU/1974/141"⟩, ⟨57, "DU/1974/141"⟩, ⟨66, "DU/1974/141"⟩, ⟨67, "DU/1974/141"⟩, ⟨70, "DU/1974/141"⟩, ⟨78, "DU/2025/1661"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨75, "DU/1990/19"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_844

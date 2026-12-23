import PlLaw.Ext

/-! DU/1997/491: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_491
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1975/105" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/713" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1974/141"⟩, ⟨23, "DU/1974/141"⟩, ⟨44, "DU/1974/141"⟩, ⟨87, "DU/1974/141"⟩, ⟨98, "DU/1991/350"⟩, ⟨98, "DU/1992/86"⟩, ⟨130, "DU/1981/122"⟩, ⟨132, "DU/1995/713"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/1975/105"⟩, ⟨46, "DU/1995/1"⟩, ⟨81, "DU/1991/408"⟩, ⟨108, "DU/1994/96"⟩, ⟨121, "DU/1994/96"⟩, ⟨124, "DU/1974/230"⟩, ⟨126, "DU/1980/6"⟩, ⟨131, "DU/1980/6"⟩, ⟨138, "DU/1991/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_491

import PlLaw.Ext

/-! DU/2003/1608: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1608
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1974/141"⟩, ⟨11, "DU/2003/844"⟩, ⟨16, "DU/1974/141"⟩, ⟨19, "DU/1999/549"⟩, ⟨32, "DU/1974/141"⟩, ⟨44, "DU/1974/141"⟩, ⟨58, "DU/1974/141"⟩, ⟨60, "DU/1974/141"⟩, ⟨68, "DU/1974/141"⟩, ⟨76, "DU/1974/141"⟩, ⟨80, "DU/1974/141"⟩, ⟨123, "DU/1974/141"⟩, ⟨125, "DU/1974/141"⟩, ⟨127, "DU/1991/234"⟩, ⟨127, "DU/1974/141"⟩, ⟨130, "DU/1991/234"⟩, ⟨139, "DU/1974/141"⟩, ⟨150, "DU/1974/141"⟩, ⟨153, "DU/1999/549"⟩, ⟨159, "DU/1974/141"⟩, ⟨162, "DU/1999/549"⟩, ⟨177, "DU/2024/1871"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1608

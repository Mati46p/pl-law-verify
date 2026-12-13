import PlLaw.Ext

/-! DU/1997/593: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_593
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/466" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1994/591"⟩, ⟨16, "DU/1996/110"⟩, ⟨42, "DU/1974/141"⟩, ⟨43, "DU/1974/141"⟩, ⟨81, "DU/1974/141"⟩, ⟨86, "DU/1974/141"⟩, ⟨103, "DU/1974/141"⟩, ⟨145, "DU/1974/141"⟩, ⟨168, "DU/1974/141"⟩, ⟨170, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/1991/408"⟩, ⟨16, "DU/1992/315"⟩, ⟨16, "DU/1995/682"⟩, ⟨191, "DU/1951/466"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_593

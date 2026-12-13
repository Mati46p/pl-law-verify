import PlLaw.Ext

/-! DU/1995/77: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_77
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/280" => .uchylony
  | "DU/1983/143" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/474" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/192"⟩, ⟨0, "DU/1991/474"⟩, ⟨34, "DU/1974/141"⟩, ⟨40, "DU/1974/141"⟩, ⟨41, "DU/1974/141"⟩, ⟨46, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1983/143"⟩, ⟨0, "DU/1985/15"⟩, ⟨0, "DU/1986/202"⟩, ⟨0, "DU/1989/21"⟩, ⟨0, "DU/1991/450"⟩, ⟨0, "DU/1991/457"⟩, ⟨0, "DU/1974/280"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_77

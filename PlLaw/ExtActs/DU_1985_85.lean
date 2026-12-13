import PlLaw.Ext

/-! DU/1985/85: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_85
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/70" => .uchylony
  | "DU/1960/119" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1972/341" => .uchylony
  | "DU/1972/342" => .uchylony
  | "DU/1972/345" => .uchylony
  | "DU/1972/81" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/231" => .uchylony
  | "DU/1974/280" => .uchylony
  | "DU/1975/91" => .uchylony
  | "DU/1982/163" => .uchylony
  | "DU/1983/139" => .uchylony
  | "DU/1983/210" => .uchylony
  | "DU/1983/79" => .uchylony
  | "DU/1983/99" => .uchylony
  | "DU/1984/270" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1964/296"⟩, ⟨10, "DU/1974/141"⟩, ⟨22, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/1983/210"⟩, ⟨28, "DU/1959/70"⟩, ⟨33, "DU/1960/119"⟩, ⟨33, "DU/1972/81"⟩, ⟨33, "DU/1974/231"⟩, ⟨33, "DU/1974/280"⟩, ⟨37, "DU/1983/139"⟩, ⟨37, "DU/1984/270"⟩, ⟨37, "DU/1972/341"⟩, ⟨41, "DU/1972/342"⟩, ⟨42, "DU/1972/345"⟩, ⟨42, "DU/1983/79"⟩, ⟨43, "DU/1983/99"⟩, ⟨46, "DU/1974/231"⟩, ⟨46, "DU/1975/91"⟩, ⟨46, "DU/1982/163"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_85

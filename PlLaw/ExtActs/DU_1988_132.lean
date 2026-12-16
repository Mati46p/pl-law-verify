import PlLaw.Ext

/-! DU/1988/132: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1988_132
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1975/106" => .uchylony
  | "DU/1979/46" => .uchylony
  | "DU/1982/111" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/268" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1984/129" => .uchylony
  | "DU/1984/181" => .uchylony
  | "DU/1984/269" => .uchylony
  | "DU/1984/96" => .uchylony
  | "DU/1985/11" => .uchylony
  | "DU/1985/50" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1986/180" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1982/19"⟩, ⟨12, "DU/1982/214"⟩, ⟨40, "DU/1985/60"⟩, ⟨41, "DU/1985/91"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1975/106"⟩, ⟨4, "DU/1979/46"⟩, ⟨6, "DU/1982/111"⟩, ⟨13, "DU/1982/268"⟩, ⟨14, "DU/1982/289"⟩, ⟨19, "DU/1984/96"⟩, ⟨22, "DU/1984/129"⟩, ⟨26, "DU/1984/181"⟩, ⟨27, "DU/1984/269"⟩, ⟨34, "DU/1985/11"⟩, ⟨35, "DU/1985/50"⟩, ⟨42, "DU/1986/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1988_132

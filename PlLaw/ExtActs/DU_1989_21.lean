import PlLaw.Ext

/-! DU/1989/21: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_21
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/280" => .uchylony
  | "DU/1982/56" => .uchylony
  | "DU/1983/143" => .uchylony
  | "DU/1983/318" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨87, "DU/1964/296"⟩, ⟨145, "DU/1964/93"⟩, ⟨153, "DU/1964/93"⟩, ⟨175, "DU/1964/296"⟩, ⟨176, "DU/1964/296"⟩, ⟨380, "DU/1964/296"⟩, ⟨394, "DU/1964/296"⟩, ⟨397, "DU/1964/296"⟩, ⟨408, "DU/1987/181"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨400, "DU/1983/143"⟩, ⟨400, "DU/1985/15"⟩, ⟨400, "DU/1986/202"⟩, ⟨400, "DU/1974/280"⟩, ⟨408, "DU/1982/56"⟩, ⟨408, "DU/1983/318"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_21

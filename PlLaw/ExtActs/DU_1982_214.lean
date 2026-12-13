import PlLaw.Ext

/-! DU/1982/214: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_214
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/276" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1963/106" => .uchylony
  | "DU/1964/278" => .uchylony
  | "DU/1964/40" => .uchylony
  | "DU/1965/318" => .uchylony
  | "DU/1967/55" => .uchylony
  | "DU/1969/98" => .uchylony
  | "DU/1973/150" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/316" => .uchylony
  | "DU/1974/317" => .uchylony
  | "DU/1975/183" => .uchylony
  | "DU/1975/91" => .uchylony
  | "DU/1980/30" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/54" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨67, "DU/1974/141"⟩, ⟨68, "DU/1974/141"⟩, ⟨146, "DU/1974/141"⟩, ⟨186, "DU/1960/168"⟩, ⟨187, "DU/1974/141"⟩, ⟨223, "DU/1982/125"⟩, ⟨223, "DU/1982/145"⟩, ⟨228, "DU/1974/141"⟩, ⟨230, "DU/1974/141"⟩, ⟨231, "DU/1974/141"⟩, ⟨232, "DU/1981/101"⟩, ⟨237, "DU/1974/141"⟩, ⟨241, "DU/1982/19"⟩, ⟨241, "DU/1982/187"⟩, ⟨244, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨116, "DU/1973/150"⟩, ⟨116, "DU/1982/54"⟩, ⟨223, "DU/1964/40"⟩, ⟨223, "DU/1967/55"⟩, ⟨223, "DU/1969/98"⟩, ⟨223, "DU/1974/316"⟩, ⟨223, "DU/1975/91"⟩, ⟨223, "DU/1975/183"⟩, ⟨226, "DU/1963/106"⟩, ⟨226, "DU/1964/278"⟩, ⟨226, "DU/1965/318"⟩, ⟨226, "DU/1974/317"⟩, ⟨226, "DU/1951/276"⟩, ⟨227, "DU/1980/30"⟩, ⟨227, "DU/1967/55"⟩, ⟨230, "DU/1975/91"⟩, ⟨231, "DU/1975/183"⟩, ⟨244, "DU/1975/91"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_214

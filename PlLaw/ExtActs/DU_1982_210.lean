import PlLaw.Ext

/-! DU/1982/210: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_210
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/61" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/281" => .uchylony
  | "DU/1975/91" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨109, "DU/1964/93"⟩, ⟨208, "DU/1974/141"⟩, ⟨243, "DU/1974/141"⟩, ⟨248, "DU/1974/141"⟩, ⟨263, "DU/1974/141"⟩, ⟨358, "DU/1974/141"⟩, ⟨542, "DU/1964/93"⟩, ⟨622, "DU/1964/93"⟩, ⟨626, "DU/1964/93"⟩, ⟨633, "DU/1964/93"⟩, ⟨657, "DU/1974/141"⟩, ⟨665, "DU/1974/141"⟩, ⟨669, "DU/1974/141"⟩, ⟨686, "DU/1974/141"⟩, ⟨702, "DU/1974/141"⟩, ⟨706, "DU/1974/141"⟩, ⟨839, "DU/1964/93"⟩, ⟨962, "DU/1964/93"⟩, ⟨967, "DU/1964/296"⟩, ⟨972, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨972, "DU/1975/91"⟩, ⟨994, "DU/1961/61"⟩, ⟨994, "DU/1974/281"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_210

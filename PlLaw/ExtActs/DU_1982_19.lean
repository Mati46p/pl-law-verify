import PlLaw.Ext

/-! DU/1982/19: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_19
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/160" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1972/114" => .uchylony
  | "DU/1973/150" => .uchylony
  | "DU/1973/89" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/234" => .obowiazujacy
  | "DU/1977/43" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1971/115"⟩, ⟨2, "DU/1975/234"⟩, ⟨314, "DU/1974/141"⟩, ⟨394, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1961/160"⟩, ⟨2, "DU/1972/114"⟩, ⟨226, "DU/1973/150"⟩, ⟨399, "DU/1972/114"⟩, ⟨399, "DU/1973/89"⟩, ⟨399, "DU/1977/43"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_19

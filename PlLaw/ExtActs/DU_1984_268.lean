import PlLaw.Ext

/-! DU/1984/268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1984_268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1965/288" => .uchylony
  | "DU/1971/254" => .uchylony
  | "DU/1974/230" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1982/267" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1983/188" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := []

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨95, "DU/1980/111"⟩, ⟨95, "DU/1982/289"⟩, ⟨98, "DU/1982/267"⟩, ⟨105, "DU/1965/288"⟩, ⟨106, "DU/1971/254"⟩, ⟨106, "DU/1974/230"⟩, ⟨107, "DU/1983/188"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1984_268

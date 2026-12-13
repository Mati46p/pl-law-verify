import PlLaw.Ext

/-! DU/1974/117: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1974_117
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1968/11" => .uchylony
  | "DU/1968/6" => .uchylony
  | "DU/1972/114" => .uchylony
  | "DU/1972/165" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1972/342" => .uchylony
  | "DU/1973/225" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := []

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨222, "DU/1968/11"⟩, ⟨222, "DU/1972/341"⟩, ⟨222, "DU/1972/342"⟩, ⟨240, "DU/1968/6"⟩, ⟨240, "DU/1972/114"⟩, ⟨240, "DU/1972/341"⟩, ⟨240, "DU/1973/225"⟩, ⟨242, "DU/1968/6"⟩, ⟨242, "DU/1972/114"⟩, ⟨242, "DU/1972/341"⟩, ⟨242, "DU/1973/225"⟩, ⟨244, "DU/1968/11"⟩, ⟨244, "DU/1972/341"⟩, ⟨244, "DU/1972/342"⟩, ⟨246, "DU/1968/6"⟩, ⟨246, "DU/1972/114"⟩, ⟨246, "DU/1972/341"⟩, ⟨246, "DU/1973/225"⟩, ⟨247, "DU/1972/165"⟩, ⟨248, "DU/1973/225"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1974_117

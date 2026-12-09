import PlLaw.Ext

/-! DU/1964/60: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1964_60
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1950/308"⟩, ⟨5, "DU/1953/124"⟩, ⟨6, "DU/1950/309"⟩, ⟨7, "DU/1959/434"⟩, ⟨10, "DU/1955/151"⟩, ⟨10, "DU/1956/189"⟩, ⟨10, "DU/1958/358"⟩, ⟨10, "DU/1962/46"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := by decide +kernel

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := by decide +kernel

end PlLaw.ExtActs.DU_1964_60

import PlLaw.Ext

/-! DU/2024/1061: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1061
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1610"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1964/93"⟩, ⟨1, "DU/2023/1890"⟩, ⟨2, "DU/2023/1933"⟩, ⟨3, "DU/2023/1615"⟩, ⟨4, "DU/2024/653"⟩, ⟨6, "DU/2023/1890"⟩, ⟨7, "DU/2023/1933"⟩, ⟨8, "DU/2023/1615"⟩, ⟨9, "DU/2024/653"⟩, ⟨489, "DU/2024/423"⟩, ⟨489, "DU/2003/592"⟩, ⟨1597, "DU/2024/372"⟩, ⟨2283, "DU/2023/285"⟩, ⟨2283, "DU/2023/1860"⟩, ⟨2283, "DU/2023/2699"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1061

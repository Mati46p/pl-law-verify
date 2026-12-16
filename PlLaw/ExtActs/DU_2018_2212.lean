import PlLaw.Ext

/-! DU/2018/2212: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2212
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/217" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/1560" => .obowiazujacy
  | "DU/2024/1761" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨74, "DU/1982/217"⟩, ⟨100, "DU/1982/217"⟩, ⟨162, "DU/2018/646"⟩, ⟨204, "DU/1964/296"⟩, ⟨212, "DU/1982/217"⟩, ⟨216, "DU/1982/217"⟩, ⟨221, "DU/1982/217"⟩, ⟨230, "DU/2009/1240"⟩, ⟨234, "DU/2009/1240"⟩, ⟨243, "DU/2009/1240"⟩, ⟨277, "DU/2018/2212"⟩, ⟨347, "DU/2024/1560"⟩, ⟨350, "DU/2024/1761"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2212

import PlLaw.Ext

/-! DU/2010/1700: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1700
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/1034" => .obowiazujacy
  | "DU/2026/160" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1974/141"⟩, ⟨19, "DU/2025/620"⟩, ⟨43, "DU/2025/620"⟩, ⟨53, "DU/1964/93"⟩, ⟨55, "DU/1964/296"⟩, ⟨93, "DU/2005/1539"⟩, ⟨100, "DU/2009/1240"⟩, ⟨109, "DU/1996/492"⟩, ⟨118, "DU/2026/1034"⟩, ⟨118, "DU/2026/160"⟩, ⟨120, "DU/2026/1034"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1700

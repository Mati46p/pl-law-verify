import PlLaw.Ext

/-! DU/1964/93: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1964_93
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2025/1172" => .obowiazujacy
  | "DU/2026/184" => .obowiazujacy
  | "DU/2026/507" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨447, "DU/2003/592"⟩, ⟨519, "DU/1964/296"⟩, ⟨527, "DU/1964/296"⟩, ⟨536, "DU/1964/59"⟩, ⟨1496, "DU/2018/2073"⟩, ⟨2154, "DU/2020/2320"⟩, ⟨2155, "DU/2020/2320"⟩, ⟨2156, "DU/2020/2320"⟩, ⟨2753, "DU/2026/184"⟩, ⟨2754, "DU/2025/1172"⟩, ⟨2761, "DU/2025/1508"⟩, ⟨2763, "DU/2026/507"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_93

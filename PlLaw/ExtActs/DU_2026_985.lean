import PlLaw.Ext

/-! DU/2026/985: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_985
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2023/614" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1964/296"⟩, ⟨19, "DU/1997/939"⟩, ⟨22, "DU/2011/715"⟩, ⟨32, "DU/1964/296"⟩, ⟨33, "DU/1964/296"⟩, ⟨44, "DU/1964/296"⟩, ⟨49, "DU/2023/614"⟩, ⟨65, "DU/1997/939"⟩, ⟨68, "DU/2011/715"⟩, ⟨76, "DU/1964/296"⟩, ⟨78, "DU/2005/1398"⟩, ⟨80, "DU/2023/614"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_985

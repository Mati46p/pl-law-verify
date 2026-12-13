import PlLaw.Ext

/-! DU/2024/1494: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1494
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1165" => .obowiazujacy
  | "DU/2024/1283" => .uchylony
  | "DU/2024/44" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/858"⟩, ⟨0, "DU/2024/1089"⟩, ⟨0, "DU/2024/1165"⟩, ⟨0, "DU/1997/776"⟩, ⟨3, "DU/1960/168"⟩, ⟨6, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/44"⟩, ⟨3, "DU/2024/572"⟩, ⟨6, "DU/2024/1283"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1494

import PlLaw.Ext

/-! DU/2023/1675: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1675
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2022/2524" => .uchylony
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2647" => .uchylony
  | "DU/2023/1545" => .uchylony
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/991" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/417"⟩, ⟨21, "DU/1991/350"⟩, ⟨22, "DU/2004/2135"⟩, ⟨29, "DU/2023/605"⟩, ⟨29, "DU/2009/419"⟩, ⟨30, "DU/2011/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1545"⟩, ⟨21, "DU/2022/2647"⟩, ⟨22, "DU/2022/2561"⟩, ⟨29, "DU/2022/2524"⟩, ⟨30, "DU/2023/991"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1675

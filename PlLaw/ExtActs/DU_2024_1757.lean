import PlLaw.Ext

/-! DU/2024/1757: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1757
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2023/1313" => .obowiazujacy
  | "DU/2023/2111" => .uchylony
  | "DU/2023/2291" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/70" => .uchylony
  | "DU/2024/1176" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/1635"⟩, ⟨0, "DU/1984/268"⟩, ⟨3, "DU/2023/1313"⟩, ⟨3, "DU/2023/2291"⟩, ⟨3, "DU/2024/1572"⟩, ⟨3, "DU/2024/1635"⟩, ⟨3, "DU/1991/31"⟩, ⟨12, "DU/2024/1222"⟩, ⟨12, "DU/2006/1635"⟩, ⟨21, "DU/2023/2760"⟩, ⟨21, "DU/2024/879"⟩, ⟨21, "DU/2024/1685"⟩, ⟨21, "DU/1997/926"⟩, ⟨34, "DU/1997/926"⟩, ⟨35, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/1176"⟩, ⟨3, "DU/2023/70"⟩, ⟨12, "DU/2023/2111"⟩, ⟨21, "DU/2023/2383"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1757

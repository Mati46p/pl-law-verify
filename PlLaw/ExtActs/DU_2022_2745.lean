import PlLaw.Ext

/-! DU/2022/2745: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2745
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2016/68" => .obowiazujacy
  | "DU/2022/1685" => .uchylony
  | "DU/2022/1747" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/68"⟩, ⟨3, "DU/2022/2687"⟩, ⟨3, "DU/1991/350"⟩, ⟨4, "DU/2022/2640"⟩, ⟨4, "DU/1992/86"⟩, ⟨5, "DU/2022/1747"⟩, ⟨5, "DU/2022/2127"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1685"⟩, ⟨3, "DU/2022/2647"⟩, ⟨4, "DU/2022/2587"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2745

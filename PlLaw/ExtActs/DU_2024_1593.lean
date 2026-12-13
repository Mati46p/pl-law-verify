import PlLaw.Ext

/-! DU/2024/1593: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1593
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/146" => .uchylony
  | "DU/2024/226" => .uchylony
  | "DU/2024/776" => .uchylony
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨14, "DU/2024/863"⟩, ⟨14, "DU/1998/930"⟩, ⟨23, "DU/2024/858"⟩, ⟨23, "DU/2024/1222"⟩, ⟨23, "DU/2004/2135"⟩, ⟨25, "DU/1991/350"⟩, ⟨27, "DU/2021/2105"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/226"⟩, ⟨14, "DU/2024/776"⟩, ⟨23, "DU/2024/146"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1593

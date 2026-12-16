import PlLaw.Ext

/-! DU/2023/2760: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_2760
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2127"⟩, ⟨76, "DU/2020/568"⟩, ⟨85, "DU/2022/2243"⟩, ⟨145, "DU/2022/2687"⟩, ⟨223, "DU/2022/1967"⟩, ⟨267, "DU/1966/151"⟩, ⟨270, "DU/1991/350"⟩, ⟨277, "DU/1997/926"⟩, ⟨278, "DU/2004/593"⟩, ⟨279, "DU/2018/2538"⟩, ⟨308, "DU/2019/1532"⟩, ⟨309, "DU/2020/568"⟩, ⟨321, "DU/2022/1"⟩, ⟨335, "DU/2022/202"⟩, ⟨338, "DU/2023/1429"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_2760

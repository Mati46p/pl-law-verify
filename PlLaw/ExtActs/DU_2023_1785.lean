import PlLaw.Ext

/-! DU/2023/1785: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1785
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1385" => .uchylony
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1704" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/556" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2127"⟩, ⟨10, "DU/1997/348"⟩, ⟨15, "DU/1997/926"⟩, ⟨16, "DU/2018/2538"⟩, ⟨22, "DU/2020/568"⟩, ⟨23, "DU/2022/2243"⟩, ⟨23, "DU/2022/2687"⟩, ⟨23, "DU/2023/295"⟩, ⟨23, "DU/2023/1113"⟩, ⟨23, "DU/2023/1681"⟩, ⟨23, "DU/2023/1693"⟩, ⟨37, "DU/2022/2687"⟩, ⟨37, "DU/2023/295"⟩, ⟨37, "DU/2023/556"⟩, ⟨37, "DU/2023/1234"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1704"⟩, ⟨10, "DU/2022/1385"⟩, ⟨15, "DU/2022/2651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1785

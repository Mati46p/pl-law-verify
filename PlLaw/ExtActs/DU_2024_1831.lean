import PlLaw.Ext

/-! DU/2024/1831: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1831
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2023/1785" => .obowiazujacy
  | "DU/2023/2131" => .uchylony
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2024/1288" => .obowiazujacy
  | "DU/2024/1622" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/1622"⟩, ⟨0, "DU/2022/2243"⟩, ⟨37, "DU/2023/2760"⟩, ⟨37, "DU/2024/879"⟩, ⟨37, "DU/2024/1685"⟩, ⟨37, "DU/1997/926"⟩, ⟨38, "DU/2018/2538"⟩, ⟨50, "DU/2020/568"⟩, ⟨52, "DU/2018/2538"⟩, ⟨55, "DU/2018/2538"⟩, ⟨59, "DU/2018/2538"⟩, ⟨62, "DU/2024/1288"⟩, ⟨62, "DU/2022/2127"⟩, ⟨69, "DU/2023/1785"⟩, ⟨70, "DU/2024/859"⟩, ⟨88, "DU/2018/9"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨37, "DU/2023/2383"⟩, ⟨88, "DU/2023/2131"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1831

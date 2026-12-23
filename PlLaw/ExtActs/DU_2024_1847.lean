import PlLaw.Ext

/-! DU/2024/1847: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1847
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1361" => .uchylony
  | "DU/2024/182" => .uchylony
  | "DU/2024/266" => .uchylony
  | "DU/2024/54" => .uchylony
  | "DU/2024/639" => .uchylony
  | "DU/2024/725" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/478"⟩, ⟨122, "DU/2024/834"⟩, ⟨122, "DU/2024/1222"⟩, ⟨122, "DU/1994/414"⟩, ⟨125, "DU/2024/834"⟩, ⟨125, "DU/2024/859"⟩, ⟨125, "DU/1997/348"⟩, ⟨133, "DU/2015/478"⟩, ⟨136, "DU/2024/834"⟩, ⟨136, "DU/2024/1089"⟩, ⟨136, "DU/2024/1222"⟩, ⟨136, "DU/2001/627"⟩, ⟨137, "DU/2019/42"⟩, ⟨160, "DU/2024/1828"⟩, ⟨160, "DU/2021/234"⟩, ⟨161, "DU/2023/1113"⟩, ⟨162, "DU/2023/1762"⟩, ⟨162, "DU/2024/859"⟩, ⟨240, "DU/2019/42"⟩, ⟨243, "DU/2019/42"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/1361"⟩, ⟨122, "DU/2024/725"⟩, ⟨125, "DU/2024/266"⟩, ⟨136, "DU/2024/54"⟩, ⟨137, "DU/2024/639"⟩, ⟨160, "DU/2024/182"⟩, ⟨240, "DU/2024/639"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1847

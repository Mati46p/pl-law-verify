import PlLaw.Ext

/-! DU/1981/122: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1981_122
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1543" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2021/1317" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2061" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1846"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1981/122"⟩, ⟨1, "DU/2022/1846"⟩, ⟨75, "DU/1964/93"⟩, ⟨161, "DU/1974/141"⟩, ⟨166, "DU/1974/141"⟩, ⟨186, "DU/2015/1543"⟩, ⟨186, "DU/1981/123"⟩, ⟨208, "DU/2019/2136"⟩, ⟨208, "DU/2000/306"⟩, ⟨260, "DU/2015/1322"⟩, ⟨261, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1317"⟩, ⟨260, "DU/2022/2061"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1981_122

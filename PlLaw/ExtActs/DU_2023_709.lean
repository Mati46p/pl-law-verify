import PlLaw.Ext

/-! DU/2023/709: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_709
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2082" => .uchylony
  | "DU/2022/2089" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2666" => .uchylony
  | "DU/2022/574" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2023/295"⟩, ⟨9, "DU/1994/591"⟩, ⟨18, "DU/2022/1700"⟩, ⟨18, "DU/2022/2140"⟩, ⟨18, "DU/2023/240"⟩, ⟨18, "DU/2023/641"⟩, ⟨18, "DU/1974/141"⟩, ⟨21, "DU/2018/1668"⟩, ⟨22, "DU/2018/1668"⟩, ⟨31, "DU/2018/1668"⟩, ⟨33, "DU/2022/2089"⟩, ⟨33, "DU/2017/2203"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2023/120"⟩, ⟨18, "DU/2022/1510"⟩, ⟨21, "DU/2022/574"⟩, ⟨33, "DU/2022/2082"⟩, ⟨33, "DU/2022/2666"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_709

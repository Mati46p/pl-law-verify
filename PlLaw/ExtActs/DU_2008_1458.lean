import PlLaw.Ext

/-! DU/2008/1458: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1458
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1593" => .uchylony
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/530" => .uchylony
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/2692" => .uchylony
  | "DU/2024/123" => .obowiazujacy
  | "DU/2024/609" => .uchylony
  | "DU/2024/721" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/721"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2008/1458"⟩, ⟨1, "DU/2024/721"⟩, ⟨74, "DU/2022/902"⟩, ⟨74, "DU/2001/1198"⟩, ⟨96, "DU/1964/93"⟩, ⟨106, "DU/1964/93"⟩, ⟨170, "DU/1974/141"⟩, ⟨175, "DU/1974/141"⟩, ⟨180, "DU/2024/721"⟩, ⟨180, "DU/1990/95"⟩, ⟨212, "DU/2024/123"⟩, ⟨212, "DU/1999/1255"⟩, ⟨240, "DU/1974/141"⟩, ⟨241, "DU/1974/141"⟩, ⟨248, "DU/1974/141"⟩, ⟨257, "DU/1974/141"⟩, ⟨286, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/530"⟩, ⟨180, "DU/2024/609"⟩, ⟨212, "DU/2023/2692"⟩, ⟨303, "DU/2001/1593"⟩, ⟨303, "DU/1990/124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1458

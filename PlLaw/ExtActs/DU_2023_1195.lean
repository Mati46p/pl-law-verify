import PlLaw.Ext

/-! DU/2023/1195: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1195
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/266" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/1188" => .uchylony
  | "DU/2022/1691" => .uchylony
  | "DU/2022/2201" => .uchylony
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1193" => .obowiazujacy
  | "DU/2023/342" => .uchylony
  | "DU/2023/406" => .uchylony
  | "DU/2023/497" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/765" => .uchylony
  | "DU/2023/824" => .uchylony
  | "DU/2023/919" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1505"⟩, ⟨34, "DU/1982/214"⟩, ⟨37, "DU/1991/266"⟩, ⟨48, "DU/1991/335"⟩, ⟨55, "DU/1996/492"⟩, ⟨56, "DU/2023/760"⟩, ⟨56, "DU/2023/919"⟩, ⟨56, "DU/2023/1123"⟩, ⟨56, "DU/2023/1193"⟩, ⟨56, "DU/2001/1371"⟩, ⟨64, "DU/2023/497"⟩, ⟨64, "DU/2006/1592"⟩, ⟨69, "DU/2016/1947"⟩, ⟨82, "DU/2021/464"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1691"⟩, ⟨34, "DU/2023/765"⟩, ⟨48, "DU/2023/824"⟩, ⟨55, "DU/2022/1188"⟩, ⟨56, "DU/2022/2201"⟩, ⟨64, "DU/2023/342"⟩, ⟨69, "DU/2023/615"⟩, ⟨82, "DU/2023/406"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1195

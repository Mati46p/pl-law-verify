import PlLaw.Ext

/-! DU/2024/1914: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1914
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2020/2361" => .obowiazujacy
  | "DU/2021/2151" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1587" => .uchylony
  | "DU/2024/1834" => .obowiazujacy
  | "DU/2024/54" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/21"⟩, ⟨11, "DU/2001/627"⟩, ⟨12, "DU/2019/1403"⟩, ⟨12, "DU/2020/2361"⟩, ⟨12, "DU/2021/2151"⟩, ⟨12, "DU/2022/2687"⟩, ⟨16, "DU/2021/2151"⟩, ⟨16, "DU/2022/2687"⟩, ⟨16, "DU/2024/1834"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1587"⟩, ⟨11, "DU/2024/54"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1914

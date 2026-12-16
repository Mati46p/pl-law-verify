import PlLaw.Ext

/-! DU/2001/1402: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1402
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/83" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/386" => .uchylony
  | "DU/2022/2509" => .uchylony
  | "DU/2023/1524" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1254" => .obowiazujacy
  | "DU/2024/1571" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1254"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/1402"⟩, ⟨1, "DU/2024/1254"⟩, ⟨2, "DU/2024/1222"⟩, ⟨2, "DU/2024/1254"⟩, ⟨2, "DU/1994/83"⟩, ⟨9, "DU/1994/83"⟩, ⟨10, "DU/1994/83"⟩, ⟨11, "DU/1994/83"⟩, ⟨34, "DU/1994/83"⟩, ⟨35, "DU/2018/1668"⟩, ⟨40, "DU/2023/1524"⟩, ⟨40, "DU/2021/1641"⟩, ⟨43, "DU/2018/1668"⟩, ⟨47, "DU/1994/83"⟩, ⟨81, "DU/1994/83"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/386"⟩, ⟨2, "DU/2022/2509"⟩, ⟨20, "DU/1999/1178"⟩, ⟨35, "DU/2024/1571"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1402

import PlLaw.Ext

/-! DU/2021/2448: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2448
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1383" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1192" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2023/1053" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/2448"⟩, ⟨0, "DU/2023/1053"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2021/2448"⟩, ⟨3, "DU/2023/1053"⟩, ⟨8, "DU/2009/1240"⟩, ⟨32, "DU/2009/1240"⟩, ⟨41, "DU/2009/1240"⟩, ⟨75, "DU/2009/1240"⟩, ⟨84, "DU/2021/1192"⟩, ⟨84, "DU/2021/2333"⟩, ⟨84, "DU/2010/618"⟩, ⟨97, "DU/2021/1162"⟩, ⟨97, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2023/1270"⟩, ⟨84, "DU/2020/1383"⟩, ⟨97, "DU/2020/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2448

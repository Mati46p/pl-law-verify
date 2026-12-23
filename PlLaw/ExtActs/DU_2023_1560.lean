import PlLaw.Ext

/-! DU/2023/1560: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1560
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1969" => .uchylony
  | "DU/2022/2057" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1280" => .uchylony
  | "DU/2023/1312" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1541" => .uchylony
  | "DU/2023/194" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/622" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/658"⟩, ⟨0, "DU/2021/2490"⟩, ⟨39, "DU/2023/240"⟩, ⟨39, "DU/2023/347"⟩, ⟨39, "DU/2023/641"⟩, ⟨39, "DU/2023/1088"⟩, ⟨39, "DU/1991/400"⟩, ⟨43, "DU/2023/1088"⟩, ⟨43, "DU/1991/351"⟩, ⟨44, "DU/2006/1410"⟩, ⟨45, "DU/2023/1123"⟩, ⟨45, "DU/2023/1234"⟩, ⟨45, "DU/2023/1312"⟩, ⟨45, "DU/2011/151"⟩, ⟨55, "DU/2023/1429"⟩, ⟨55, "DU/1994/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/194"⟩, ⟨39, "DU/2022/1969"⟩, ⟨43, "DU/2022/2057"⟩, ⟨44, "DU/2023/1541"⟩, ⟨45, "DU/2023/622"⟩, ⟨55, "DU/2023/1280"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1560

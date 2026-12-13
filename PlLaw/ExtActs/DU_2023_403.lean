import PlLaw.Ext

/-! DU/2023/403: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_403
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2018/416" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2022/1125" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/447" => .uchylony
  | "DU/2023/181" => .obowiazujacy
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨18, "DU/2023/181"⟩, ⟨18, "DU/2023/289"⟩, ⟨18, "DU/2023/326"⟩, ⟨18, "DU/2005/1398"⟩, ⟨19, "DU/2022/1700"⟩, ⟨19, "DU/2022/2140"⟩, ⟨19, "DU/2011/887"⟩, ⟨20, "DU/2018/416"⟩, ⟨28, "DU/2022/2600"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1805"⟩, ⟨18, "DU/2022/1125"⟩, ⟨19, "DU/2022/447"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_403

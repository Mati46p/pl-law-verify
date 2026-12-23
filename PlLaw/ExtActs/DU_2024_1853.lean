import PlLaw.Ext

/-! DU/2024/1853: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1853
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/2778" => .uchylony
  | "DU/2024/1006" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1289" => .uchylony
  | "DU/2024/1847" => .obowiazujacy
  | "DU/2024/54" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/317"⟩, ⟨19, "DU/2024/834"⟩, ⟨19, "DU/2024/1089"⟩, ⟨19, "DU/2024/1222"⟩, ⟨19, "DU/2024/1847"⟩, ⟨19, "DU/2001/627"⟩, ⟨20, "DU/2011/13"⟩, ⟨25, "DU/2021/2269"⟩, ⟨25, "DU/2023/1681"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/1289"⟩, ⟨19, "DU/2024/54"⟩, ⟨20, "DU/2023/2778"⟩, ⟨25, "DU/2024/1006"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1853

import PlLaw.Ext

/-! DU/2026/1347: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1347
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2023/553" => .obowiazujacy
  | "DU/2025/1535" => .obowiazujacy
  | "DU/2025/303" => .obowiazujacy
  | "DU/2025/759" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/478"⟩, ⟨4, "DU/1991/350"⟩, ⟨4, "DU/2019/2019"⟩, ⟨4, "DU/2023/553"⟩, ⟨27, "DU/1982/210"⟩, ⟨87, "DU/1991/350"⟩, ⟨88, "DU/1994/414"⟩, ⟨89, "DU/1997/348"⟩, ⟨95, "DU/2019/42"⟩, ⟨100, "DU/2019/2019"⟩, ⟨103, "DU/2021/1093"⟩, ⟨106, "DU/2023/553"⟩, ⟨107, "DU/2025/303"⟩, ⟨113, "DU/2025/759"⟩, ⟨113, "DU/2016/961"⟩, ⟨114, "DU/2004/76"⟩, ⟨175, "DU/2025/1535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1347

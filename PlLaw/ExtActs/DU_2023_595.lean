import PlLaw.Ext

/-! DU/2023/595: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_595
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/18" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2021/1484" => .uchylony
  | "DU/2021/1941" => .uchylony
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1072" => .uchylony
  | "DU/2022/1261" => .obowiazujacy
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2569" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/273" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/789"⟩, ⟨77, "DU/2022/974"⟩, ⟨77, "DU/2001/18"⟩, ⟨149, "DU/2023/326"⟩, ⟨149, "DU/2023/412"⟩, ⟨149, "DU/2003/592"⟩, ⟨155, "DU/2008/1227"⟩, ⟨158, "DU/2022/1846"⟩, ⟨158, "DU/2015/1265"⟩, ⟨159, "DU/2022/1261"⟩, ⟨159, "DU/2022/1504"⟩, ⟨159, "DU/2022/2185"⟩, ⟨159, "DU/2022/2687"⟩, ⟨159, "DU/2011/981"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1484"⟩, ⟨77, "DU/2021/1941"⟩, ⟨149, "DU/2022/2569"⟩, ⟨155, "DU/2022/1029"⟩, ⟨158, "DU/2022/273"⟩, ⟨159, "DU/2022/1072"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_595

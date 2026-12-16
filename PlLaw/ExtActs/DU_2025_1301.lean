import PlLaw.Ext

/-! DU/2025/1301: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1301
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1052" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨1, "DU/1992/86"⟩, ⟨2, "DU/1997/152"⟩, ⟨12, "DU/1997/776"⟩, ⟨13, "DU/2005/565"⟩, ⟨14, "DU/2010/1427"⟩, ⟨21, "DU/2011/887"⟩, ⟨21, "DU/2016/195"⟩, ⟨22, "DU/2011/1039"⟩, ⟨25, "DU/2016/195"⟩, ⟨38, "DU/2022/583"⟩, ⟨60, "DU/2005/565"⟩, ⟨95, "DU/2009/1052"⟩, ⟨95, "DU/2017/59"⟩, ⟨125, "DU/2024/858"⟩, ⟨169, "DU/2011/235"⟩, ⟨171, "DU/2011/235"⟩, ⟨172, "DU/2011/235"⟩, ⟨175, "DU/2024/1572"⟩, ⟨221, "DU/2024/854"⟩, ⟨221, "DU/1991/350"⟩, ⟨221, "DU/1997/776"⟩, ⟨221, "DU/2010/1427"⟩, ⟨221, "DU/2016/195"⟩, ⟨221, "DU/2024/858"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1301

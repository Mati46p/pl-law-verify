import PlLaw.Ext

/-! DU/2024/854: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_854
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/583"⟩, ⟨121, "DU/1991/350"⟩, ⟨122, "DU/1991/425"⟩, ⟨123, "DU/1992/86"⟩, ⟨124, "DU/1997/152"⟩, ⟨134, "DU/2003/1176"⟩, ⟨141, "DU/2010/1427"⟩, ⟨151, "DU/2011/1039"⟩, ⟨156, "DU/2017/59"⟩, ⟨157, "DU/2022/350"⟩, ⟨158, "DU/2023/1234"⟩, ⟨186, "DU/1983/173"⟩, ⟨197, "DU/2013/1650"⟩, ⟨199, "DU/2011/887"⟩, ⟨200, "DU/2011/887"⟩, ⟨202, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_854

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
  | "DU/2020/164" => .uchylony
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1302" => .uchylony
  | "DU/2023/1504" => .uchylony
  | "DU/2023/1516" => .uchylony
  | "DU/2023/1617" => .obowiazujacy
  | "DU/2023/1831" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/2805" => .uchylony
  | "DU/2024/167" => .uchylony
  | "DU/2024/177" => .uchylony
  | "DU/2024/226" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/736" => .uchylony
  | "DU/2024/737" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/743" => .obowiazujacy
  | "DU/2024/750" => .uchylony
  | "DU/2024/769" => .uchylony
  | "DU/2024/814" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/232"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2022/583"⟩, ⟨119, "DU/2024/232"⟩, ⟨119, "DU/1991/350"⟩, ⟨120, "DU/1991/425"⟩, ⟨121, "DU/2024/232"⟩, ⟨121, "DU/1992/86"⟩, ⟨122, "DU/2023/1617"⟩, ⟨122, "DU/2023/1831"⟩, ⟨122, "DU/2023/1972"⟩, ⟨122, "DU/1997/152"⟩, ⟨132, "DU/2003/1176"⟩, ⟨139, "DU/2010/1427"⟩, ⟨147, "DU/2011/1039"⟩, ⟨152, "DU/2017/59"⟩, ⟨153, "DU/2022/350"⟩, ⟨154, "DU/2023/1234"⟩, ⟨181, "DU/1983/173"⟩, ⟨192, "DU/2013/1650"⟩, ⟨194, "DU/2024/742"⟩, ⟨194, "DU/2024/743"⟩, ⟨194, "DU/2011/887"⟩, ⟨195, "DU/2011/887"⟩, ⟨197, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/167"⟩, ⟨119, "DU/2024/226"⟩, ⟨120, "DU/2024/750"⟩, ⟨121, "DU/2023/2805"⟩, ⟨122, "DU/2023/1516"⟩, ⟨132, "DU/2023/1504"⟩, ⟨139, "DU/2024/736"⟩, ⟨147, "DU/2024/814"⟩, ⟨152, "DU/2024/737"⟩, ⟨153, "DU/2023/1302"⟩, ⟨153, "DU/2023/1941"⟩, ⟨181, "DU/2020/164"⟩, ⟨192, "DU/2024/769"⟩, ⟨194, "DU/2024/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_854

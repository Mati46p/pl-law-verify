import PlLaw.Ext

/-! DU/2026/1123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/235"⟩, ⟨107, "DU/1990/179"⟩, ⟨110, "DU/1990/462"⟩, ⟨113, "DU/1991/350"⟩, ⟨116, "DU/1991/400"⟩, ⟨119, "DU/1992/86"⟩, ⟨120, "DU/1992/254"⟩, ⟨121, "DU/1994/163"⟩, ⟨122, "DU/1999/636"⟩, ⟨122, "DU/2011/235"⟩, ⟨123, "DU/2001/1070"⟩, ⟨124, "DU/2002/676"⟩, ⟨127, "DU/2006/708"⟩, ⟨130, "DU/2006/710"⟩, ⟨133, "DU/2006/1225"⟩, ⟨136, "DU/2010/523"⟩, ⟨139, "DU/2011/1039"⟩, ⟨142, "DU/2011/1385"⟩, ⟨144, "DU/2011/235"⟩, ⟨154, "DU/2016/177"⟩, ⟨155, "DU/2017/59"⟩, ⟨162, "DU/2018/5"⟩, ⟨163, "DU/2018/138"⟩, ⟨166, "DU/2018/729"⟩, ⟨169, "DU/2020/374"⟩, ⟨169, "DU/2011/235"⟩, ⟨170, "DU/2022/655"⟩, ⟨173, "DU/2024/858"⟩, ⟨195, "DU/2025/620"⟩, ⟨267, "DU/2019/2019"⟩, ⟨277, "DU/2023/1234"⟩, ⟨298, "DU/1990/179"⟩, ⟨298, "DU/1992/86"⟩, ⟨298, "DU/1999/636"⟩, ⟨298, "DU/2006/708"⟩, ⟨298, "DU/2010/523"⟩, ⟨298, "DU/2016/177"⟩, ⟨298, "DU/2018/729"⟩, ⟨298, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1123

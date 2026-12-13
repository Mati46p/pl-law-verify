import PlLaw.Ext

/-! DU/2022/1730: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1730
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2019/1287" => .obowiazujacy
  | "DU/2020/1551" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1082" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1672" => .uchylony
  | "DU/2021/1762" => .uchylony
  | "DU/2021/1915" => .uchylony
  | "DU/2021/1930" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2445" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1383" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1713" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2022/835" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/935"⟩, ⟨0, "DU/2022/1116"⟩, ⟨0, "DU/2022/1700"⟩, ⟨0, "DU/1982/19"⟩, ⟨152, "DU/2022/583"⟩, ⟨152, "DU/2022/1116"⟩, ⟨152, "DU/2022/1700"⟩, ⟨152, "DU/1991/425"⟩, ⟨156, "DU/2022/835"⟩, ⟨156, "DU/2022/1079"⟩, ⟨156, "DU/2022/1301"⟩, ⟨156, "DU/2022/1488"⟩, ⟨156, "DU/2022/1713"⟩, ⟨156, "DU/2016/1947"⟩, ⟨159, "DU/2022/655"⟩, ⟨159, "DU/2022/1079"⟩, ⟨159, "DU/2022/1116"⟩, ⟨159, "DU/2022/1383"⟩, ⟨159, "DU/2022/1700"⟩, ⟨159, "DU/2017/59"⟩, ⟨162, "DU/2022/1116"⟩, ⟨162, "DU/2022/1692"⟩, ⟨162, "DU/2017/2203"⟩, ⟨167, "DU/2020/568"⟩, ⟨178, "DU/2019/1287"⟩, ⟨193, "DU/2021/1618"⟩, ⟨198, "DU/2021/1491"⟩, ⟨198, "DU/2021/2052"⟩, ⟨198, "DU/2022/1301"⟩, ⟨198, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1762"⟩, ⟨152, "DU/2021/1915"⟩, ⟨155, "DU/2021/1672"⟩, ⟨155, "DU/2003/1966"⟩, ⟨156, "DU/2022/813"⟩, ⟨159, "DU/2021/1082"⟩, ⟨162, "DU/2021/1930"⟩, ⟨162, "DU/2021/2445"⟩, ⟨193, "DU/2020/1551"⟩, ⟨198, "DU/2021/735"⟩, ⟨234, "DU/2021/2445"⟩, ⟨243, "DU/2021/2445"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1730

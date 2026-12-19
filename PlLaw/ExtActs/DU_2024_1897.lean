import PlLaw.Ext

/-! DU/2024/1897: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1897
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2731" => .obowiazujacy
  | "DU/2023/1831" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2024"⟩, ⟨5, "DU/2011/1039"⟩, ⟨19, "DU/2018/1668"⟩, ⟨26, "DU/1997/152"⟩, ⟨55, "DU/2001/18"⟩, ⟨56, "DU/2006/1592"⟩, ⟨59, "DU/2009/419"⟩, ⟨62, "DU/2008/1570"⟩, ⟨63, "DU/2011/654"⟩, ⟨72, "DU/2011/657"⟩, ⟨75, "DU/2011/1039"⟩, ⟨76, "DU/2018/2024"⟩, ⟨77, "DU/2016/2259"⟩, ⟨78, "DU/2017/599"⟩, ⟨81, "DU/2017/2217"⟩, ⟨91, "DU/2018/1668"⟩, ⟨137, "DU/2018/2024"⟩, ⟨149, "DU/2019/447"⟩, ⟨150, "DU/2020/1291"⟩, ⟨151, "DU/2021/97"⟩, ⟨152, "DU/2021/2469"⟩, ⟨153, "DU/2022/2280"⟩, ⟨156, "DU/2022/2705"⟩, ⟨168, "DU/2022/2731"⟩, ⟨169, "DU/2023/1831"⟩, ⟨170, "DU/2023/1972"⟩, ⟨182, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1897

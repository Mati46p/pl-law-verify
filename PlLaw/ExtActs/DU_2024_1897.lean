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
  | "DU/2022/2527" => .uchylony
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2731" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1831" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/2064" => .uchylony
  | "DU/2023/2125" => .uchylony
  | "DU/2023/2187" => .uchylony
  | "DU/2023/2465" => .uchylony
  | "DU/2023/506" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/125" => .uchylony
  | "DU/2024/1277" => .uchylony
  | "DU/2024/1287" => .uchylony
  | "DU/2024/1571" => .uchylony
  | "DU/2024/1632" => .uchylony
  | "DU/2024/1666" => .uchylony
  | "DU/2024/1823" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2024/570" => .uchylony
  | "DU/2024/676" => .uchylony
  | "DU/2024/69" => .uchylony
  | "DU/2024/799" => .uchylony
  | "DU/2024/814" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/924" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2024"⟩, ⟨5, "DU/2011/1039"⟩, ⟨16, "DU/2018/1668"⟩, ⟨21, "DU/1997/152"⟩, ⟨46, "DU/2001/18"⟩, ⟨47, "DU/2006/1592"⟩, ⟨50, "DU/2009/419"⟩, ⟨53, "DU/2008/1570"⟩, ⟨54, "DU/2011/654"⟩, ⟨63, "DU/2011/657"⟩, ⟨66, "DU/2024/854"⟩, ⟨66, "DU/2011/1039"⟩, ⟨67, "DU/2018/2024"⟩, ⟨137, "DU/2024/834"⟩, ⟨137, "DU/2024/1823"⟩, ⟨137, "DU/2016/2259"⟩, ⟨138, "DU/2017/599"⟩, ⟨141, "DU/2017/2217"⟩, ⟨151, "DU/2024/1871"⟩, ⟨151, "DU/2018/1668"⟩, ⟨194, "DU/2018/2024"⟩, ⟨206, "DU/2019/447"⟩, ⟨207, "DU/2020/1291"⟩, ⟨208, "DU/2021/97"⟩, ⟨209, "DU/2021/2469"⟩, ⟨209, "DU/2023/1972"⟩, ⟨210, "DU/2022/2280"⟩, ⟨213, "DU/2022/2705"⟩, ⟨225, "DU/2022/2731"⟩, ⟨226, "DU/2023/1831"⟩, ⟨227, "DU/2023/1972"⟩, ⟨239, "DU/2024/878"⟩, ⟨239, "DU/2024/1222"⟩, ⟨239, "DU/2024/1871"⟩, ⟨239, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/570"⟩, ⟨21, "DU/2024/1287"⟩, ⟨46, "DU/2024/1277"⟩, ⟨47, "DU/2024/1632"⟩, ⟨50, "DU/2024/69"⟩, ⟨53, "DU/2024/924"⟩, ⟨54, "DU/2024/799"⟩, ⟨63, "DU/2023/2465"⟩, ⟨66, "DU/2024/814"⟩, ⟨137, "DU/2024/125"⟩, ⟨138, "DU/2023/506"⟩, ⟨141, "DU/2022/2527"⟩, ⟨151, "DU/2024/1571"⟩, ⟨206, "DU/2023/2064"⟩, ⟨208, "DU/2024/676"⟩, ⟨210, "DU/2023/2125"⟩, ⟨213, "DU/2023/2187"⟩, ⟨226, "DU/2024/1666"⟩, ⟨239, "DU/2023/1465"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1897

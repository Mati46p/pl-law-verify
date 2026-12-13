import PlLaw.Ext

/-! DU/2023/1890: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1890
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2020/1792" => .uchylony
  | "DU/2021/1484" => .uchylony
  | "DU/2021/1812" => .uchylony
  | "DU/2022/2556" => .uchylony
  | "DU/2022/2569" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1173" => .uchylony
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1501" => .obowiazujacy
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1610" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/162" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1719" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/595" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | "DU/2023/892" => .uchylony
  | "DU/2023/977" => .uchylony
  | "DU/2023/979" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1113"⟩, ⟨0, "DU/2023/1501"⟩, ⟨0, "DU/2023/1506"⟩, ⟨0, "DU/2023/1688"⟩, ⟨0, "DU/2023/1719"⟩, ⟨0, "DU/2008/1227"⟩, ⟨25, "DU/2015/1265"⟩, ⟨72, "DU/2023/1615"⟩, ⟨72, "DU/1964/93"⟩, ⟨73, "DU/1994/414"⟩, ⟨74, "DU/2001/18"⟩, ⟨79, "DU/2001/627"⟩, ⟨82, "DU/2023/1506"⟩, ⟨82, "DU/2023/1597"⟩, ⟨82, "DU/2023/1688"⟩, ⟨82, "DU/2003/717"⟩, ⟨90, "DU/2003/721"⟩, ⟨106, "DU/2023/326"⟩, ⟨106, "DU/2023/412"⟩, ⟨106, "DU/2023/595"⟩, ⟨106, "DU/2023/1688"⟩, ⟨106, "DU/2003/592"⟩, ⟨111, "DU/2023/1688"⟩, ⟨111, "DU/2004/880"⟩, ⟨126, "DU/2007/859"⟩, ⟨149, "DU/2010/963"⟩, ⟨153, "DU/2023/595"⟩, ⟨153, "DU/2023/1688"⟩, ⟨153, "DU/2011/789"⟩, ⟨170, "DU/2023/1688"⟩, ⟨170, "DU/2017/1566"⟩, ⟨175, "DU/2023/1113"⟩, ⟨175, "DU/2023/1688"⟩, ⟨175, "DU/2018/1089"⟩, ⟨182, "DU/2009/340"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1094"⟩, ⟨72, "DU/2023/1610"⟩, ⟨73, "DU/2023/682"⟩, ⟨74, "DU/2023/1173"⟩, ⟨79, "DU/2022/2556"⟩, ⟨82, "DU/2023/977"⟩, ⟨90, "DU/2023/162"⟩, ⟨106, "DU/2022/2569"⟩, ⟨111, "DU/2023/1336"⟩, ⟨126, "DU/2020/1792"⟩, ⟨149, "DU/2021/1812"⟩, ⟨153, "DU/2021/1484"⟩, ⟨170, "DU/2023/1478"⟩, ⟨175, "DU/2023/892"⟩, ⟨182, "DU/2023/979"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1890

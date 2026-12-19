import PlLaw.Ext

/-! DU/2026/815: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_815
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/1501" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2026/815" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2007/590"⟩, ⟨40, "DU/1985/60"⟩, ⟨41, "DU/1990/179"⟩, ⟨44, "DU/1990/462"⟩, ⟨47, "DU/1991/351"⟩, ⟨48, "DU/1991/464"⟩, ⟨49, "DU/1997/740"⟩, ⟨64, "DU/2021/234"⟩, ⟨70, "DU/2021/234"⟩, ⟨73, "DU/2001/1353"⟩, ⟨76, "DU/2002/676"⟩, ⟨80, "DU/2003/789"⟩, ⟨81, "DU/2008/1055"⟩, ⟨86, "DU/2010/404"⟩, ⟨106, "DU/2010/675"⟩, ⟨107, "DU/2013/21"⟩, ⟨108, "DU/2013/628"⟩, ⟨112, "DU/2008/1055"⟩, ⟨118, "DU/2015/1272"⟩, ⟨119, "DU/2016/904"⟩, ⟨133, "DU/2017/1566"⟩, ⟨134, "DU/2018/138"⟩, ⟨137, "DU/2018/1560"⟩, ⟨138, "DU/2007/590"⟩, ⟨140, "DU/2007/590"⟩, ⟨141, "DU/2007/590"⟩, ⟨142, "DU/2007/590"⟩, ⟨144, "DU/2021/255"⟩, ⟨205, "DU/2021/2333"⟩, ⟨206, "DU/2022/655"⟩, ⟨207, "DU/2007/590"⟩, ⟨209, "DU/2022/2127"⟩, ⟨210, "DU/2023/1501"⟩, ⟨211, "DU/2024/1221"⟩, ⟨212, "DU/2024/1907"⟩, ⟨686, "DU/2026/815"⟩, ⟨686, "DU/2011/981"⟩, ⟨686, "DU/1997/348"⟩, ⟨686, "DU/2011/789"⟩, ⟨686, "DU/2002/1112"⟩, ⟨686, "DU/2003/789"⟩, ⟨686, "DU/2001/43"⟩, ⟨686, "DU/2011/1368"⟩, ⟨686, "DU/1985/60"⟩, ⟨686, "DU/1997/939"⟩, ⟨686, "DU/2005/1538"⟩, ⟨686, "DU/2011/654"⟩, ⟨686, "DU/1997/681"⟩, ⟨686, "DU/2001/1381"⟩, ⟨686, "DU/2022/974"⟩, ⟨686, "DU/2001/747"⟩, ⟨686, "DU/2009/1240"⟩, ⟨686, "DU/2017/1566"⟩, ⟨686, "DU/1997/43"⟩, ⟨686, "DU/2024/1221"⟩, ⟨686, "DU/2012/1529"⟩, ⟨686, "DU/2013/21"⟩, ⟨686, "DU/1995/439"⟩, ⟨688, "DU/1985/60"⟩, ⟨688, "DU/1991/464"⟩, ⟨688, "DU/2002/676"⟩, ⟨688, "DU/2010/404"⟩, ⟨688, "DU/2010/675"⟩, ⟨688, "DU/2015/1272"⟩, ⟨688, "DU/2018/1560"⟩, ⟨688, "DU/2022/655"⟩, ⟨688, "DU/2023/1501"⟩, ⟨688, "DU/2024/1907"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_815

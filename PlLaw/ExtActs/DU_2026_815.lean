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
def okRefs : List ExtRef := [⟨0, "DU/2007/590"⟩, ⟨40, "DU/1985/60"⟩, ⟨41, "DU/1990/179"⟩, ⟨44, "DU/1990/462"⟩, ⟨47, "DU/1991/351"⟩, ⟨48, "DU/1991/464"⟩, ⟨49, "DU/1997/740"⟩, ⟨69, "DU/2021/234"⟩, ⟨72, "DU/2001/1353"⟩, ⟨75, "DU/2002/676"⟩, ⟨79, "DU/2003/789"⟩, ⟨80, "DU/2008/1055"⟩, ⟨85, "DU/2010/404"⟩, ⟨105, "DU/2010/675"⟩, ⟨106, "DU/2013/21"⟩, ⟨107, "DU/2013/628"⟩, ⟨111, "DU/2008/1055"⟩, ⟨117, "DU/2015/1272"⟩, ⟨118, "DU/2016/904"⟩, ⟨132, "DU/2017/1566"⟩, ⟨133, "DU/2018/138"⟩, ⟨136, "DU/2018/1560"⟩, ⟨137, "DU/2007/590"⟩, ⟨139, "DU/2007/590"⟩, ⟨140, "DU/2007/590"⟩, ⟨141, "DU/2007/590"⟩, ⟨143, "DU/2021/255"⟩, ⟨204, "DU/2021/2333"⟩, ⟨205, "DU/2022/655"⟩, ⟨206, "DU/2007/590"⟩, ⟨208, "DU/2022/2127"⟩, ⟨209, "DU/2023/1501"⟩, ⟨210, "DU/2024/1221"⟩, ⟨211, "DU/2024/1907"⟩, ⟨685, "DU/2026/815"⟩, ⟨685, "DU/2011/981"⟩, ⟨685, "DU/1997/348"⟩, ⟨685, "DU/2011/789"⟩, ⟨685, "DU/2002/1112"⟩, ⟨685, "DU/2003/789"⟩, ⟨685, "DU/2001/43"⟩, ⟨685, "DU/2011/1368"⟩, ⟨685, "DU/1985/60"⟩, ⟨685, "DU/1997/939"⟩, ⟨685, "DU/2005/1538"⟩, ⟨685, "DU/2011/654"⟩, ⟨685, "DU/1997/681"⟩, ⟨685, "DU/2001/1381"⟩, ⟨685, "DU/2022/974"⟩, ⟨685, "DU/2001/747"⟩, ⟨685, "DU/2009/1240"⟩, ⟨685, "DU/2017/1566"⟩, ⟨685, "DU/1997/43"⟩, ⟨685, "DU/2024/1221"⟩, ⟨685, "DU/2012/1529"⟩, ⟨685, "DU/2013/21"⟩, ⟨685, "DU/1995/439"⟩, ⟨687, "DU/1985/60"⟩, ⟨687, "DU/1991/464"⟩, ⟨687, "DU/2002/676"⟩, ⟨687, "DU/2010/404"⟩, ⟨687, "DU/2010/675"⟩, ⟨687, "DU/2015/1272"⟩, ⟨687, "DU/2018/1560"⟩, ⟨687, "DU/2022/655"⟩, ⟨687, "DU/2023/1501"⟩, ⟨687, "DU/2024/1907"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_815

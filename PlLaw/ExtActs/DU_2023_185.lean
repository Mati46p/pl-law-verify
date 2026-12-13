import PlLaw.Ext

/-! DU/2023/185: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_185
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1082" => .uchylony
  | "DU/2021/1961" => .uchylony
  | "DU/2021/1992" => .obowiazujacy
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2224" => .uchylony
  | "DU/2021/2268" => .uchylony
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/2354" => .uchylony
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1264" => .uchylony
  | "DU/2022/1383" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/1666" => .uchylony
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/2082" => .uchylony
  | "DU/2022/2089" => .obowiazujacy
  | "DU/2022/2456" => .obowiazujacy
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2597" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2666" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/2702" => .uchylony
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2745" => .obowiazujacy
  | "DU/2022/377" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/684" => .obowiazujacy
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | "DU/2023/103" => .uchylony
  | "DU/2023/129" => .uchylony
  | "DU/2023/171" => .uchylony
  | "DU/2023/28" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2600"⟩, ⟨0, "DU/2022/583"⟩, ⟨88, "DU/2022/2600"⟩, ⟨88, "DU/1990/179"⟩, ⟨93, "DU/2022/1115"⟩, ⟨93, "DU/2022/1855"⟩, ⟨93, "DU/2022/2600"⟩, ⟨93, "DU/1990/462"⟩, ⟨96, "DU/2022/2687"⟩, ⟨96, "DU/2022/2745"⟩, ⟨96, "DU/2023/28"⟩, ⟨96, "DU/1991/350"⟩, ⟨97, "DU/2022/2640"⟩, ⟨97, "DU/2022/2745"⟩, ⟨97, "DU/1992/86"⟩, ⟨100, "DU/2022/807"⟩, ⟨100, "DU/2022/1561"⟩, ⟨100, "DU/2022/2456"⟩, ⟨100, "DU/1995/654"⟩, ⟨105, "DU/2000/1250"⟩, ⟨106, "DU/2022/1383"⟩, ⟨106, "DU/2003/1176"⟩, ⟨120, "DU/2004/593"⟩, ⟨124, "DU/2022/1561"⟩, ⟨124, "DU/2022/2456"⟩, ⟨124, "DU/2023/28"⟩, ⟨124, "DU/2006/1844"⟩, ⟨127, "DU/2011/814"⟩, ⟨128, "DU/2022/2705"⟩, ⟨128, "DU/2011/1039"⟩, ⟨129, "DU/2013/1650"⟩, ⟨136, "DU/2016/1947"⟩, ⟨139, "DU/2017/59"⟩, ⟨140, "DU/2022/807"⟩, ⟨140, "DU/2022/1561"⟩, ⟨140, "DU/2017/1529"⟩, ⟨141, "DU/2020/374"⟩, ⟨142, "DU/2021/1992"⟩, ⟨145, "DU/2021/2333"⟩, ⟨145, "DU/2022/655"⟩, ⟨146, "DU/2022/684"⟩, ⟨146, "DU/2022/830"⟩, ⟨146, "DU/2022/1715"⟩, ⟨162, "DU/2022/835"⟩, ⟨194, "DU/2022/2089"⟩, ⟨194, "DU/2017/2203"⟩, ⟨194, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/103"⟩, ⟨88, "DU/2023/171"⟩, ⟨93, "DU/2022/1061"⟩, ⟨96, "DU/2022/2647"⟩, ⟨97, "DU/2022/2587"⟩, ⟨100, "DU/2021/2224"⟩, ⟨105, "DU/2022/1666"⟩, ⟨106, "DU/2022/1264"⟩, ⟨120, "DU/2021/2268"⟩, ⟨124, "DU/2022/377"⟩, ⟨127, "DU/2022/2597"⟩, ⟨128, "DU/2022/2702"⟩, ⟨129, "DU/2021/2354"⟩, ⟨136, "DU/2022/813"⟩, ⟨139, "DU/2021/1082"⟩, ⟨140, "DU/2021/1961"⟩, ⟨141, "DU/2021/2095"⟩, ⟨162, "DU/2023/129"⟩, ⟨194, "DU/2022/2082"⟩, ⟨194, "DU/2022/2666"⟩, ⟨194, "DU/2021/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_185

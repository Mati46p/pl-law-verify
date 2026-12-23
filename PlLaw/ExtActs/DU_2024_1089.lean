import PlLaw.Ext

/-! DU/2024/1089: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1089
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/689" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/408" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/823" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2022/1409" => .uchylony
  | "DU/2022/1854" => .uchylony
  | "DU/2022/2463" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1087" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1352" => .uchylony
  | "DU/2023/1608" => .uchylony
  | "DU/2023/1641" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/2496" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2023/96" => .uchylony
  | "DU/2024/1006" => .uchylony
  | "DU/2024/1026" => .uchylony
  | "DU/2024/1087" => .uchylony
  | "DU/2024/127" => .uchylony
  | "DU/2024/145" => .uchylony
  | "DU/2024/167" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/248" => .uchylony
  | "DU/2024/264" => .uchylony
  | "DU/2024/296" => .uchylony
  | "DU/2024/340" => .uchylony
  | "DU/2024/44" => .uchylony
  | "DU/2024/475" => .uchylony
  | "DU/2024/527" => .uchylony
  | "DU/2024/531" => .uchylony
  | "DU/2024/54" => .uchylony
  | "DU/2024/589" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/78" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | "DU/2024/915" => .uchylony
  | "DU/2024/925" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨27, "DU/1990/179"⟩, ⟨28, "DU/1990/462"⟩, ⟨29, "DU/1991/400"⟩, ⟨30, "DU/1991/464"⟩, ⟨31, "DU/1995/654"⟩, ⟨35, "DU/2024/858"⟩, ⟨35, "DU/1997/776"⟩, ⟨38, "DU/1999/689"⟩, ⟨43, "DU/2024/834"⟩, ⟨43, "DU/2001/627"⟩, ⟨44, "DU/2002/1922"⟩, ⟨45, "DU/2023/1688"⟩, ⟨45, "DU/2023/1890"⟩, ⟨45, "DU/2004/880"⟩, ⟨46, "DU/2024/742"⟩, ⟨46, "DU/2024/858"⟩, ⟨46, "DU/2024/863"⟩, ⟨47, "DU/2006/1121"⟩, ⟨48, "DU/2006/1829"⟩, ⟨49, "DU/2008/1459"⟩, ⟨52, "DU/2011/408"⟩, ⟨55, "DU/2016/542"⟩, ⟨56, "DU/2017/1529"⟩, ⟨59, "DU/2017/1566"⟩, ⟨60, "DU/2018/1668"⟩, ⟨67, "DU/2024/863"⟩, ⟨67, "DU/2018/2192"⟩, ⟨70, "DU/2019/534"⟩, ⟨71, "DU/2019/823"⟩, ⟨74, "DU/2020/374"⟩, ⟨79, "DU/2020/568"⟩, ⟨82, "DU/2021/2133"⟩, ⟨85, "DU/2024/834"⟩, ⟨85, "DU/2022/655"⟩, ⟨88, "DU/2024/232"⟩, ⟨88, "DU/2024/834"⟩, ⟨88, "DU/2024/854"⟩, ⟨88, "DU/2024/858"⟩, ⟨88, "DU/2022/583"⟩, ⟨94, "DU/2022/2463"⟩, ⟨95, "DU/2023/1641"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1270"⟩, ⟨27, "DU/2024/145"⟩, ⟨27, "DU/2024/1006"⟩, ⟨28, "DU/2024/915"⟩, ⟨29, "DU/2024/127"⟩, ⟨30, "DU/2024/589"⟩, ⟨31, "DU/2024/527"⟩, ⟨35, "DU/2024/44"⟩, ⟨38, "DU/2023/1608"⟩, ⟨43, "DU/2024/54"⟩, ⟨44, "DU/2023/1352"⟩, ⟨45, "DU/2023/1336"⟩, ⟨46, "DU/2024/475"⟩, ⟨46, "DU/2004/1001"⟩, ⟨47, "DU/2023/1087"⟩, ⟨48, "DU/2024/78"⟩, ⟨49, "DU/2023/2496"⟩, ⟨52, "DU/2023/96"⟩, ⟨55, "DU/2022/1854"⟩, ⟨56, "DU/2024/1026"⟩, ⟨59, "DU/2024/1087"⟩, ⟨60, "DU/2023/742"⟩, ⟨67, "DU/2024/296"⟩, ⟨70, "DU/2024/925"⟩, ⟨71, "DU/2022/1409"⟩, ⟨74, "DU/2024/340"⟩, ⟨82, "DU/2024/531"⟩, ⟨85, "DU/2024/248"⟩, ⟨88, "DU/2024/167"⟩, ⟨94, "DU/2024/264"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1089

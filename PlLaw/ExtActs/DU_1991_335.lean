import PlLaw.Ext

/-! DU/1991/335: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_335
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/1340" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1594" => .uchylony
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/1645" => .obowiazujacy
  | "DU/2020/2065" => .obowiazujacy
  | "DU/2021/214" => .uchylony
  | "DU/2022/1113" => .uchylony
  | "DU/2022/1622" => .uchylony
  | "DU/2022/1691" => .uchylony
  | "DU/2022/1816" => .obowiazujacy
  | "DU/2022/2336" => .obowiazujacy
  | "DU/2022/546" => .obowiazujacy
  | "DU/2023/1053" => .obowiazujacy
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1206" => .obowiazujacy
  | "DU/2023/1469" => .uchylony
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1719" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1852" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1917" => .uchylony
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/202" => .uchylony
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/215" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2496" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/547" => .obowiazujacy
  | "DU/2023/589" => .uchylony
  | "DU/2023/824" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/54" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1991/335"⟩, ⟨1, "DU/2023/1195"⟩, ⟨2, "DU/2023/1719"⟩, ⟨4, "DU/2023/1195"⟩, ⟨5, "DU/2023/1719"⟩, ⟨10, "DU/2001/627"⟩, ⟨17, "DU/2020/2065"⟩, ⟨17, "DU/2015/881"⟩, ⟨18, "DU/2022/546"⟩, ⟨18, "DU/2001/811"⟩, ⟨20, "DU/2023/1852"⟩, ⟨20, "DU/2015/1688"⟩, ⟨21, "DU/2023/1852"⟩, ⟨21, "DU/2009/666"⟩, ⟨22, "DU/2023/1597"⟩, ⟨22, "DU/2023/1688"⟩, ⟨22, "DU/2023/1852"⟩, ⟨22, "DU/2023/2029"⟩, ⟨22, "DU/2013/21"⟩, ⟨23, "DU/2023/1852"⟩, ⟨23, "DU/1996/622"⟩, ⟨38, "DU/2008/1227"⟩, ⟨42, "DU/2022/2336"⟩, ⟨42, "DU/2008/865"⟩, ⟨43, "DU/2023/1719"⟩, ⟨46, "DU/2022/1816"⟩, ⟨46, "DU/2011/322"⟩, ⟨52, "DU/2023/2029"⟩, ⟨52, "DU/2015/1223"⟩, ⟨53, "DU/2001/627"⟩, ⟨58, "DU/2023/1688"⟩, ⟨58, "DU/2023/1890"⟩, ⟨58, "DU/2023/1963"⟩, ⟨58, "DU/2023/2029"⟩, ⟨58, "DU/2017/1566"⟩, ⟨59, "DU/2016/1340"⟩, ⟨60, "DU/2010/489"⟩, ⟨61, "DU/2020/1645"⟩, ⟨61, "DU/2019/1680"⟩, ⟨62, "DU/2020/1339"⟩, ⟨63, "DU/2008/1459"⟩, ⟨63, "DU/2018/646"⟩, ⟨65, "DU/1971/114"⟩, ⟨116, "DU/1964/93"⟩, ⟨140, "DU/2015/1223"⟩, ⟨177, "DU/2001/627"⟩, ⟨187, "DU/2018/646"⟩, ⟨191, "DU/1960/168"⟩, ⟨205, "DU/2023/1195"⟩, ⟨205, "DU/2023/1598"⟩, ⟨205, "DU/2008/1505"⟩, ⟨208, "DU/1982/214"⟩, ⟨225, "DU/2008/1505"⟩, ⟨226, "DU/2008/1505"⟩, ⟨274, "DU/2018/646"⟩, ⟨275, "DU/2018/646"⟩, ⟨286, "DU/2023/1615"⟩, ⟨286, "DU/2023/1688"⟩, ⟨286, "DU/2023/1762"⟩, ⟨286, "DU/1989/163"⟩, ⟨298, "DU/2023/547"⟩, ⟨298, "DU/2023/1053"⟩, ⟨298, "DU/2023/1088"⟩, ⟨298, "DU/2023/1489"⟩, ⟨298, "DU/2023/1963"⟩, ⟨298, "DU/2013/628"⟩, ⟨312, "DU/2023/1206"⟩, ⟨312, "DU/2019/125"⟩, ⟨347, "DU/2023/1705"⟩, ⟨347, "DU/2023/1860"⟩, ⟨347, "DU/2002/1270"⟩, ⟨380, "DU/2015/1223"⟩, ⟨385, "DU/2015/1223"⟩, ⟨388, "DU/2008/1227"⟩, ⟨404, "DU/2001/627"⟩, ⟨422, "DU/2001/627"⟩, ⟨440, "DU/2008/1227"⟩, ⟨441, "DU/2001/627"⟩, ⟨448, "DU/2023/215"⟩, ⟨448, "DU/2002/1360"⟩, ⟨449, "DU/2002/1360"⟩, ⟨495, "DU/1983/173"⟩, ⟨506, "DU/2001/627"⟩, ⟨525, "DU/2023/2760"⟩, ⟨525, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/824"⟩, ⟨10, "DU/2024/54"⟩, ⟨20, "DU/2022/1622"⟩, ⟨21, "DU/2022/1113"⟩, ⟨22, "DU/2023/1587"⟩, ⟨23, "DU/2023/1469"⟩, ⟨38, "DU/2023/1094"⟩, ⟨52, "DU/2023/589"⟩, ⟨58, "DU/2023/1478"⟩, ⟨59, "DU/2019/1594"⟩, ⟨60, "DU/2021/214"⟩, ⟨63, "DU/2023/2496"⟩, ⟨63, "DU/2024/236"⟩, ⟨205, "DU/2022/1691"⟩, ⟨208, "DU/2023/1917"⟩, ⟨286, "DU/2023/1752"⟩, ⟨298, "DU/2023/202"⟩, ⟨347, "DU/2023/1634"⟩, ⟨495, "DU/2020/164"⟩, ⟨525, "DU/2023/2383"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_335

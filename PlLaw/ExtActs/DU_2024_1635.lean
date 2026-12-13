import PlLaw.Ext

/-! DU/2024/1635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2010/992" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2016/519" => .uchylony
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2019/229" => .uchylony
  | "DU/2019/669" => .uchylony
  | "DU/2019/888" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/2241" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1087" => .uchylony
  | "DU/2023/1313" => .obowiazujacy
  | "DU/2023/2291" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/489" => .uchylony
  | "DU/2023/70" => .uchylony
  | "DU/2023/702" => .uchylony
  | "DU/2023/802" => .uchylony
  | "DU/2024/1004" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/113" => .uchylony
  | "DU/2024/1176" => .uchylony
  | "DU/2024/1440" => .uchylony
  | "DU/2024/1446" => .uchylony
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/226" => .uchylony
  | "DU/2024/303" => .uchylony
  | "DU/2024/352" => .uchylony
  | "DU/2024/372" => .uchylony
  | "DU/2024/386" => .uchylony
  | "DU/2024/388" => .uchylony
  | "DU/2024/419" => .uchylony
  | "DU/2024/654" => .uchylony
  | "DU/2024/737" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/268"⟩, ⟨3, "DU/1990/461"⟩, ⟨4, "DU/2023/1313"⟩, ⟨4, "DU/2023/2291"⟩, ⟨4, "DU/2024/1572"⟩, ⟨4, "DU/1991/31"⟩, ⟨5, "DU/1991/350"⟩, ⟨6, "DU/1995/654"⟩, ⟨7, "DU/2000/1158"⟩, ⟨10, "DU/2000/1252"⟩, ⟨11, "DU/2002/1682"⟩, ⟨12, "DU/2003/1143"⟩, ⟨13, "DU/2004/1291"⟩, ⟨14, "DU/2006/651"⟩, ⟨15, "DU/2024/1089"⟩, ⟨15, "DU/2006/1121"⟩, ⟨16, "DU/2004/1291"⟩, ⟨17, "DU/2004/1291"⟩, ⟨18, "DU/2024/1473"⟩, ⟨18, "DU/2024/1572"⟩, ⟨18, "DU/2008/1459"⟩, ⟨28, "DU/2009/666"⟩, ⟨29, "DU/2010/992"⟩, ⟨32, "DU/2024/1473"⟩, ⟨32, "DU/2011/1385"⟩, ⟨35, "DU/2013/1291"⟩, ⟨36, "DU/2024/854"⟩, ⟨36, "DU/2024/1562"⟩, ⟨36, "DU/2017/59"⟩, ⟨37, "DU/2018/1716"⟩, ⟨38, "DU/2018/2073"⟩, ⟨39, "DU/2024/834"⟩, ⟨40, "DU/2022/1812"⟩, ⟨41, "DU/2023/28"⟩, ⟨47, "DU/2024/834"⟩, ⟨47, "DU/2024/859"⟩, ⟨47, "DU/2022/2687"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/1176"⟩, ⟨3, "DU/2024/388"⟩, ⟨4, "DU/2023/70"⟩, ⟨5, "DU/2024/226"⟩, ⟨6, "DU/2024/1440"⟩, ⟨7, "DU/2024/419"⟩, ⟨10, "DU/2024/352"⟩, ⟨11, "DU/2019/888"⟩, ⟨12, "DU/2022/2241"⟩, ⟨13, "DU/2023/702"⟩, ⟨14, "DU/2023/802"⟩, ⟨15, "DU/2023/1087"⟩, ⟨18, "DU/2024/1446"⟩, ⟨28, "DU/2024/1004"⟩, ⟨29, "DU/2016/519"⟩, ⟨32, "DU/2024/654"⟩, ⟨35, "DU/2019/669"⟩, ⟨36, "DU/2024/737"⟩, ⟨37, "DU/2024/386"⟩, ⟨38, "DU/2024/372"⟩, ⟨39, "DU/2023/489"⟩, ⟨39, "DU/2019/229"⟩, ⟨40, "DU/2024/113"⟩, ⟨47, "DU/2024/303"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1635

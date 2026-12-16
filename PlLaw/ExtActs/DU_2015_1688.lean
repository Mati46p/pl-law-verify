import PlLaw.Ext

/-! DU/2015/1688: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1688
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/1495" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2011/1060" => .obowiazujacy
  | "DU/2013/1155" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1792" => .uchylony
  | "DU/2020/2065" => .obowiazujacy
  | "DU/2022/1113" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1622" => .uchylony
  | "DU/2022/2013" => .obowiazujacy
  | "DU/2023/1173" => .uchylony
  | "DU/2023/1206" => .obowiazujacy
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1852" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/215" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/702" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/977" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/312" => .uchylony
  | "DU/2024/399" => .uchylony
  | "DU/2024/54" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1852"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/1688"⟩, ⟨1, "DU/2023/1852"⟩, ⟨22, "DU/2023/1206"⟩, ⟨22, "DU/2019/125"⟩, ⟨26, "DU/2023/1597"⟩, ⟨26, "DU/2023/1688"⟩, ⟨26, "DU/2023/1852"⟩, ⟨26, "DU/2023/2029"⟩, ⟨26, "DU/2013/21"⟩, ⟨28, "DU/2013/21"⟩, ⟨33, "DU/2013/21"⟩, ⟨35, "DU/2013/21"⟩, ⟨37, "DU/2018/646"⟩, ⟨60, "DU/2013/21"⟩, ⟨74, "DU/2023/215"⟩, ⟨74, "DU/2002/1360"⟩, ⟨116, "DU/2004/1291"⟩, ⟨120, "DU/2013/21"⟩, ⟨125, "DU/2023/2760"⟩, ⟨125, "DU/1997/926"⟩, ⟨135, "DU/2005/565"⟩, ⟨181, "DU/2013/21"⟩, ⟨233, "DU/2013/21"⟩, ⟨234, "DU/2013/21"⟩, ⟨243, "DU/2003/717"⟩, ⟨245, "DU/1996/622"⟩, ⟨248, "DU/2013/21"⟩, ⟨252, "DU/2003/717"⟩, ⟨254, "DU/2013/21"⟩, ⟨270, "DU/2013/21"⟩, ⟨306, "DU/2020/2065"⟩, ⟨306, "DU/2015/881"⟩, ⟨316, "DU/2023/1852"⟩, ⟨316, "DU/2009/666"⟩, ⟨329, "DU/2013/21"⟩, ⟨331, "DU/2013/21"⟩, ⟨342, "DU/2013/21"⟩, ⟨355, "DU/2013/21"⟩, ⟨366, "DU/2013/21"⟩, ⟨390, "DU/1997/926"⟩, ⟨424, "DU/2013/21"⟩, ⟨465, "DU/2004/1291"⟩, ⟨480, "DU/1997/926"⟩, ⟨515, "DU/2023/1890"⟩, ⟨515, "DU/2007/859"⟩, ⟨517, "DU/2013/21"⟩, ⟨525, "DU/2013/21"⟩, ⟨537, "DU/2001/25"⟩, ⟨590, "DU/2009/666"⟩, ⟨614, "DU/1997/926"⟩, ⟨616, "DU/2013/21"⟩, ⟨621, "DU/2023/1963"⟩, ⟨621, "DU/2001/1148"⟩, ⟨674, "DU/2022/2013"⟩, ⟨674, "DU/2011/1060"⟩, ⟨702, "DU/2023/803"⟩, ⟨702, "DU/1960/168"⟩, ⟨756, "DU/2001/1148"⟩, ⟨796, "DU/2013/21"⟩, ⟨797, "DU/2013/21"⟩, ⟨814, "DU/2023/1890"⟩, ⟨814, "DU/2001/18"⟩, ⟨818, "DU/2015/881"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1622"⟩, ⟨26, "DU/2023/1587"⟩, ⟨28, "DU/2024/54"⟩, ⟨37, "DU/2024/236"⟩, ⟨116, "DU/2023/702"⟩, ⟨125, "DU/2023/2383"⟩, ⟨135, "DU/2024/307"⟩, ⟨243, "DU/2023/977"⟩, ⟨245, "DU/2024/399"⟩, ⟨316, "DU/2022/1113"⟩, ⟨515, "DU/2020/1792"⟩, ⟨537, "DU/2024/312"⟩, ⟨621, "DU/2022/1124"⟩, ⟨702, "DU/2023/775"⟩, ⟨771, "DU/2013/1155"⟩, ⟨771, "DU/2005/1495"⟩, ⟨814, "DU/2023/1173"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1688

import PlLaw.Ext

/-! DU/2021/1551: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1551
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1907" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2022/840" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1719" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/824" => .uchylony
  | "DU/2023/951" => .obowiazujacy
  | "DU/2023/977" => .uchylony
  | "DU/2024/18" => .obowiazujacy
  | "DU/2024/278" => .obowiazujacy
  | "DU/2024/320" => .uchylony
  | "DU/2024/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1551"⟩, ⟨0, "DU/2023/1688"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2021/1551"⟩, ⟨3, "DU/2023/1688"⟩, ⟨13, "DU/2023/1615"⟩, ⟨13, "DU/2023/1688"⟩, ⟨13, "DU/2023/1762"⟩, ⟨13, "DU/1989/163"⟩, ⟨15, "DU/2023/1720"⟩, ⟨15, "DU/2019/2019"⟩, ⟨16, "DU/1997/741"⟩, ⟨18, "DU/1997/741"⟩, ⟨22, "DU/2023/803"⟩, ⟨22, "DU/1994/414"⟩, ⟨22, "DU/1997/741"⟩, ⟨22, "DU/1960/168"⟩, ⟨60, "DU/2009/1240"⟩, ⟨71, "DU/2020/1907"⟩, ⟨71, "DU/2016/1202"⟩, ⟨82, "DU/2009/1240"⟩, ⟨124, "DU/2019/2019"⟩, ⟨130, "DU/2024/18"⟩, ⟨130, "DU/2024/96"⟩, ⟨130, "DU/2000/1037"⟩, ⟨152, "DU/1997/741"⟩, ⟨165, "DU/2023/951"⟩, ⟨165, "DU/2023/1688"⟩, ⟨165, "DU/2023/1904"⟩, ⟨165, "DU/2003/1568"⟩, ⟨166, "DU/1985/60"⟩, ⟨168, "DU/1989/163"⟩, ⟨169, "DU/2023/1195"⟩, ⟨169, "DU/2023/1719"⟩, ⟨169, "DU/1991/335"⟩, ⟨188, "DU/1997/741"⟩, ⟨199, "DU/1960/168"⟩, ⟨200, "DU/1960/168"⟩, ⟨201, "DU/1960/168"⟩, ⟨226, "DU/2008/1227"⟩, ⟨228, "DU/2024/278"⟩, ⟨228, "DU/2015/1777"⟩, ⟨228, "DU/2003/717"⟩, ⟨238, "DU/2023/1688"⟩, ⟨238, "DU/2023/1890"⟩, ⟨238, "DU/2004/880"⟩, ⟨252, "DU/2003/1568"⟩, ⟨261, "DU/2023/1688"⟩, ⟨261, "DU/2023/1890"⟩, ⟨261, "DU/2023/1963"⟩, ⟨261, "DU/2023/2029"⟩, ⟨261, "DU/2017/1566"⟩, ⟨262, "DU/2017/1566"⟩, ⟨263, "DU/2017/1566"⟩, ⟨269, "DU/2008/1227"⟩, ⟨297, "DU/1997/741"⟩, ⟨312, "DU/1997/741"⟩, ⟨313, "DU/1997/741"⟩, ⟨327, "DU/1997/741"⟩, ⟨328, "DU/1997/741"⟩, ⟨329, "DU/1997/741"⟩, ⟨331, "DU/1997/741"⟩, ⟨346, "DU/1997/741"⟩, ⟨353, "DU/1960/168"⟩, ⟨355, "DU/1960/168"⟩, ⟨357, "DU/2023/1705"⟩, ⟨357, "DU/2023/1860"⟩, ⟨357, "DU/2002/1270"⟩, ⟨359, "DU/2008/1227"⟩, ⟨360, "DU/2008/1227"⟩, ⟨363, "DU/1960/168"⟩, ⟨364, "DU/1960/168"⟩, ⟨365, "DU/1960/168"⟩, ⟨366, "DU/1960/168"⟩, ⟨369, "DU/2008/1227"⟩, ⟨372, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2023/1752"⟩, ⟨15, "DU/2023/1605"⟩, ⟨16, "DU/2023/344"⟩, ⟨22, "DU/2023/682"⟩, ⟨22, "DU/2023/775"⟩, ⟨60, "DU/2023/1270"⟩, ⟨165, "DU/2022/840"⟩, ⟨166, "DU/2024/320"⟩, ⟨168, "DU/2023/977"⟩, ⟨169, "DU/2023/824"⟩, ⟨226, "DU/2023/1094"⟩, ⟨238, "DU/2023/1336"⟩, ⟨261, "DU/2023/1478"⟩, ⟨357, "DU/2023/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1551

import PlLaw.Ext

/-! DU/2021/1641: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1641
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1446" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/194" => .uchylony
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/213" => .obowiazujacy
  | "DU/2021/324" => .uchylony
  | "DU/2021/386" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1722" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2393" => .obowiazujacy
  | "DU/2022/2509" => .uchylony
  | "DU/2022/385" => .obowiazujacy
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/122" => .uchylony
  | "DU/2023/259" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/57" => .uchylony
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1641"⟩, ⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2021/1641"⟩, ⟨3, "DU/2022/1700"⟩, ⟨8, "DU/2023/1088"⟩, ⟨8, "DU/2018/1668"⟩, ⟨22, "DU/2009/1240"⟩, ⟨31, "DU/2022/1812"⟩, ⟨31, "DU/2022/1933"⟩, ⟨31, "DU/2022/2185"⟩, ⟨31, "DU/2023/412"⟩, ⟨31, "DU/2023/825"⟩, ⟨31, "DU/2019/2019"⟩, ⟨37, "DU/2022/1722"⟩, ⟨37, "DU/1993/34"⟩, ⟨38, "DU/2022/385"⟩, ⟨38, "DU/2022/2393"⟩, ⟨38, "DU/1991/493"⟩, ⟨38, "DU/1997/24"⟩, ⟨38, "DU/1997/539"⟩, ⟨39, "DU/2018/1668"⟩, ⟨41, "DU/1997/539"⟩, ⟨45, "DU/2017/59"⟩, ⟨45, "DU/1997/539"⟩, ⟨49, "DU/2022/1700"⟩, ⟨49, "DU/2023/289"⟩, ⟨62, "DU/2022/2185"⟩, ⟨62, "DU/2023/588"⟩, ⟨62, "DU/2001/508"⟩, ⟨63, "DU/2021/213"⟩, ⟨63, "DU/1994/83"⟩, ⟨63, "DU/2001/1402"⟩, ⟨63, "DU/2003/1300"⟩, ⟨64, "DU/1983/173"⟩, ⟨65, "DU/2007/590"⟩, ⟨80, "DU/2005/565"⟩, ⟨102, "DU/1994/83"⟩, ⟨102, "DU/2003/1300"⟩, ⟨128, "DU/2018/1668"⟩, ⟨135, "DU/2018/1668"⟩, ⟨194, "DU/2005/565"⟩, ⟨232, "DU/1994/83"⟩, ⟨232, "DU/2003/1300"⟩, ⟨285, "DU/1994/83"⟩, ⟨285, "DU/2003/1300"⟩, ⟨285, "DU/2001/508"⟩, ⟨295, "DU/2023/803"⟩, ⟨295, "DU/1960/168"⟩, ⟨296, "DU/2023/803"⟩, ⟨296, "DU/2002/1270"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2023/742"⟩, ⟨22, "DU/2022/1634"⟩, ⟨31, "DU/2022/1710"⟩, ⟨38, "DU/2020/194"⟩, ⟨45, "DU/2023/900"⟩, ⟨62, "DU/2021/324"⟩, ⟨63, "DU/2022/2509"⟩, ⟨63, "DU/2021/386"⟩, ⟨64, "DU/2020/164"⟩, ⟨65, "DU/2023/122"⟩, ⟨80, "DU/2023/57"⟩, ⟨295, "DU/2023/775"⟩, ⟨296, "DU/2023/259"⟩, ⟨340, "DU/2019/1446"⟩, ⟨340, "DU/2016/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1641

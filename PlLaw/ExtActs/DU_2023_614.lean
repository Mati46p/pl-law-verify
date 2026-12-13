import PlLaw.Ext

/-! DU/2023/614: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_614
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/75" => .uchylony
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1349" => .obowiazujacy
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/2089" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1655" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2095" => .uchylony
  | "DU/2021/210" => .uchylony
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1125" => .uchylony
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2100" => .uchylony
  | "DU/2022/2283" => .uchylony
  | "DU/2022/2500" => .uchylony
  | "DU/2022/2582" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2022/896" => .uchylony
  | "DU/2022/924" => .uchylony
  | "DU/2023/146" => .uchylony
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/181" => .obowiazujacy
  | "DU/2023/217" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/403" => .obowiazujacy
  | "DU/2023/511" => .obowiazujacy
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/590" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨231, "DU/1966/151"⟩, ⟨239, "DU/1982/147"⟩, ⟨242, "DU/1995/702"⟩, ⟨243, "DU/2022/2707"⟩, ⟨243, "DU/2023/180"⟩, ⟨243, "DU/2023/326"⟩, ⟨243, "DU/2023/511"⟩, ⟨243, "DU/2023/556"⟩, ⟨243, "DU/1997/926"⟩, ⟨244, "DU/1998/887"⟩, ⟨245, "DU/2022/2642"⟩, ⟨245, "DU/2023/289"⟩, ⟨245, "DU/2001/1070"⟩, ⟨251, "DU/2018/5"⟩, ⟨254, "DU/2019/1349"⟩, ⟨254, "DU/2004/1843"⟩, ⟨259, "DU/2023/181"⟩, ⟨259, "DU/2023/289"⟩, ⟨259, "DU/2023/326"⟩, ⟨259, "DU/2023/403"⟩, ⟨259, "DU/2023/535"⟩, ⟨259, "DU/2005/1398"⟩, ⟨271, "DU/2012/855"⟩, ⟨272, "DU/2015/1311"⟩, ⟨275, "DU/2022/2640"⟩, ⟨275, "DU/2015/1844"⟩, ⟨276, "DU/2016/2261"⟩, ⟨277, "DU/2018/770"⟩, ⟨282, "DU/2018/771"⟩, ⟨292, "DU/2019/1469"⟩, ⟨292, "DU/2019/2089"⟩, ⟨292, "DU/2020/1086"⟩, ⟨293, "DU/2020/374"⟩, ⟨319, "DU/2022/1933"⟩, ⟨319, "DU/2022/2042"⟩, ⟨319, "DU/2021/1655"⟩, ⟨319, "DU/2012/1529"⟩, ⟨329, "DU/2022/1855"⟩, ⟨329, "DU/2022/2582"⟩, ⟨329, "DU/2022/2600"⟩, ⟨329, "DU/2023/289"⟩, ⟨329, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1805"⟩, ⟨231, "DU/2022/479"⟩, ⟨239, "DU/2023/146"⟩, ⟨242, "DU/2022/2500"⟩, ⟨243, "DU/2022/2651"⟩, ⟨244, "DU/2022/1009"⟩, ⟨245, "DU/2023/217"⟩, ⟨251, "DU/2002/2052"⟩, ⟨254, "DU/2018/75"⟩, ⟨259, "DU/2022/1125"⟩, ⟨271, "DU/2022/924"⟩, ⟨275, "DU/2022/2283"⟩, ⟨276, "DU/2022/2100"⟩, ⟨277, "DU/2021/210"⟩, ⟨282, "DU/2023/590"⟩, ⟨293, "DU/2021/2095"⟩, ⟨319, "DU/2022/896"⟩, ⟨329, "DU/2022/1375"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_614

import PlLaw.Ext

/-! DU/2016/64: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_64
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2009/17" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1233" => .uchylony
  | "DU/2011/1520" => .uchylony
  | "DU/2012/131" => .uchylony
  | "DU/2012/184" => .obowiazujacy
  | "DU/2012/631" => .uchylony
  | "DU/2012/977" => .obowiazujacy
  | "DU/2014/1039" => .uchylony
  | "DU/2014/803" => .obowiazujacy
  | "DU/2015/1123" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/130" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/579" => .obowiazujacy
  | "DU/2020/1796" => .uchylony
  | "DU/2020/2159" => .uchylony
  | "DU/2020/224" => .uchylony
  | "DU/2020/226" => .uchylony
  | "DU/2020/2261" => .obowiazujacy
  | "DU/2022/470" => .uchylony
  | "DU/2022/97" => .uchylony
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2023/2048" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1237" => .obowiazujacy
  | "DU/2024/1370" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/419" => .uchylony
  | "DU/2024/534" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/737" => .uchylony
  | "DU/2024/750" => .uchylony
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/925" => .uchylony
  | "DU/2024/949" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/2005"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2016/64"⟩, ⟨1, "DU/2023/2005"⟩, ⟨19, "DU/2024/854"⟩, ⟨19, "DU/2018/1668"⟩, ⟨19, "DU/1991/425"⟩, ⟨27, "DU/2024/854"⟩, ⟨27, "DU/2024/1089"⟩, ⟨27, "DU/2017/59"⟩, ⟨27, "DU/2018/1668"⟩, ⟨27, "DU/2010/619"⟩, ⟨27, "DU/2010/618"⟩, ⟨27, "DU/2019/534"⟩, ⟨28, "DU/2018/1668"⟩, ⟨30, "DU/1989/92"⟩, ⟨35, "DU/1997/943"⟩, ⟨40, "DU/2000/1158"⟩, ⟨46, "DU/2024/1222"⟩, ⟨46, "DU/2005/565"⟩, ⟨128, "DU/1991/425"⟩, ⟨129, "DU/1991/425"⟩, ⟨130, "DU/1991/425"⟩, ⟨130, "DU/2017/59"⟩, ⟨132, "DU/1989/92"⟩, ⟨132, "DU/2017/59"⟩, ⟨134, "DU/1991/425"⟩, ⟨135, "DU/1991/425"⟩, ⟨136, "DU/2017/59"⟩, ⟨137, "DU/1991/425"⟩, ⟨138, "DU/1991/425"⟩, ⟨139, "DU/2017/59"⟩, ⟨141, "DU/1991/425"⟩, ⟨141, "DU/2017/59"⟩, ⟨153, "DU/2017/59"⟩, ⟨176, "DU/2017/59"⟩, ⟨178, "DU/2018/1668"⟩, ⟨187, "DU/2024/1222"⟩, ⟨187, "DU/2018/649"⟩, ⟨204, "DU/2017/59"⟩, ⟨213, "DU/2005/565"⟩, ⟨215, "DU/2019/579"⟩, ⟨215, "DU/2020/2261"⟩, ⟨215, "DU/2024/1166"⟩, ⟨215, "DU/1991/235"⟩, ⟨215, "DU/1989/195"⟩, ⟨215, "DU/1989/104"⟩, ⟨215, "DU/2010/857"⟩, ⟨215, "DU/2000/1158"⟩, ⟨237, "DU/2017/59"⟩, ⟨246, "DU/2005/565"⟩, ⟨250, "DU/2005/565"⟩, ⟨284, "DU/1960/168"⟩, ⟨285, "DU/2018/1668"⟩, ⟨361, "DU/1960/168"⟩, ⟨397, "DU/2018/1668"⟩, ⟨397, "DU/2019/534"⟩, ⟨419, "DU/2018/649"⟩, ⟨431, "DU/2005/565"⟩, ⟨445, "DU/1960/168"⟩, ⟨451, "DU/2017/59"⟩, ⟨500, "DU/2017/59"⟩, ⟨501, "DU/2017/59"⟩, ⟨525, "DU/2018/649"⟩, ⟨540, "DU/2005/565"⟩, ⟨553, "DU/1960/168"⟩, ⟨582, "DU/2024/1237"⟩, ⟨582, "DU/1964/93"⟩, ⟨606, "DU/2017/59"⟩, ⟨651, "DU/2011/1092"⟩, ⟨713, "DU/2024/1222"⟩, ⟨713, "DU/2018/646"⟩, ⟨724, "DU/1960/168"⟩, ⟨775, "DU/2017/59"⟩, ⟨781, "DU/2018/1668"⟩, ⟨781, "DU/2019/534"⟩, ⟨791, "DU/2018/1668"⟩, ⟨791, "DU/2019/534"⟩, ⟨830, "DU/2015/1240"⟩, ⟨831, "DU/2015/1240"⟩, ⟨837, "DU/2024/949"⟩, ⟨837, "DU/2005/759"⟩, ⟨876, "DU/1989/92"⟩, ⟨891, "DU/2012/977"⟩, ⟨891, "DU/2014/803"⟩, ⟨892, "DU/2012/184"⟩, ⟨892, "DU/2015/130"⟩, ⟨892, "DU/2015/1123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/226"⟩, ⟨19, "DU/2023/742"⟩, ⟨19, "DU/2024/750"⟩, ⟨27, "DU/2024/737"⟩, ⟨27, "DU/2020/1796"⟩, ⟨27, "DU/2024/534"⟩, ⟨27, "DU/2024/925"⟩, ⟨30, "DU/2020/2159"⟩, ⟨35, "DU/2024/1370"⟩, ⟨40, "DU/2024/419"⟩, ⟨46, "DU/2024/307"⟩, ⟨187, "DU/2022/470"⟩, ⟨215, "DU/2022/97"⟩, ⟨215, "DU/2023/2048"⟩, ⟨284, "DU/2024/572"⟩, ⟨582, "DU/2024/1061"⟩, ⟨651, "DU/2020/224"⟩, ⟨713, "DU/2024/236"⟩, ⟨830, "DU/2018/2232"⟩, ⟨890, "DU/2009/17"⟩, ⟨893, "DU/2011/1520"⟩, ⟨894, "DU/2011/1233"⟩, ⟨895, "DU/2012/131"⟩, ⟨896, "DU/2012/631"⟩, ⟨897, "DU/2014/1039"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_64

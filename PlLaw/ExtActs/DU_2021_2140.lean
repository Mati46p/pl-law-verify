import PlLaw.Ext

/-! DU/2021/2140: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2140
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/1130" => .obowiazujacy
  | "DU/2018/124" => .uchylony
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/1881" => .uchylony
  | "DU/2019/823" => .obowiazujacy
  | "DU/2020/1198" => .uchylony
  | "DU/2020/1208" => .uchylony
  | "DU/2020/1228" => .uchylony
  | "DU/2020/1349" => .uchylony
  | "DU/2020/1400" => .uchylony
  | "DU/2020/1896" => .uchylony
  | "DU/2020/2059" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/415" => .uchylony
  | "DU/2020/842" => .uchylony
  | "DU/2021/102" => .uchylony
  | "DU/2021/1060" => .uchylony
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/1130" => .uchylony
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/140" => .uchylony
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1588" => .uchylony
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/1666" => .obowiazujacy
  | "DU/2021/1844" => .uchylony
  | "DU/2021/187" => .obowiazujacy
  | "DU/2021/1907" => .uchylony
  | "DU/2021/1983" => .uchylony
  | "DU/2021/328" => .uchylony
  | "DU/2021/355" => .obowiazujacy
  | "DU/2021/605" => .uchylony
  | "DU/2021/680" => .obowiazujacy
  | "DU/2021/815" => .obowiazujacy
  | "DU/2021/994" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/355"⟩, ⟨0, "DU/2021/680"⟩, ⟨0, "DU/2021/1505"⟩, ⟨0, "DU/2021/1595"⟩, ⟨0, "DU/2005/1538"⟩, ⟨203, "DU/1997/939"⟩, ⟨217, "DU/1997/940"⟩, ⟨218, "DU/2021/680"⟩, ⟨218, "DU/2000/1252"⟩, ⟨219, "DU/2020/2320"⟩, ⟨219, "DU/2021/1080"⟩, ⟨219, "DU/2021/1177"⟩, ⟨219, "DU/2021/1598"⟩, ⟨219, "DU/2003/535"⟩, ⟨220, "DU/2021/680"⟩, ⟨220, "DU/2021/1598"⟩, ⟨220, "DU/2003/594"⟩, ⟨226, "DU/2021/1595"⟩, ⟨226, "DU/2004/1546"⟩, ⟨229, "DU/2020/2320"⟩, ⟨229, "DU/2021/355"⟩, ⟨229, "DU/2005/1537"⟩, ⟨253, "DU/2005/1539"⟩, ⟨254, "DU/2021/680"⟩, ⟨254, "DU/2021/815"⟩, ⟨254, "DU/2021/1598"⟩, ⟨254, "DU/2006/1119"⟩, ⟨257, "DU/2012/855"⟩, ⟨260, "DU/2019/1798"⟩, ⟨260, "DU/2021/1598"⟩, ⟨260, "DU/2010/226"⟩, ⟨271, "DU/2021/1814"⟩, ⟨271, "DU/2011/1175"⟩, ⟨272, "DU/2021/187"⟩, ⟨272, "DU/2015/238"⟩, ⟨275, "DU/2015/978"⟩, ⟨282, "DU/2021/680"⟩, ⟨282, "DU/2021/1598"⟩, ⟨282, "DU/2015/1513"⟩, ⟨288, "DU/2005/1538"⟩, ⟨289, "DU/2005/1538"⟩, ⟨292, "DU/2005/1538"⟩, ⟨293, "DU/2005/1538"⟩, ⟨296, "DU/2005/1538"⟩, ⟨297, "DU/2005/1538"⟩, ⟨299, "DU/2005/1538"⟩, ⟨300, "DU/2005/1538"⟩, ⟨302, "DU/2005/1538"⟩, ⟨304, "DU/2005/1538"⟩, ⟨305, "DU/2005/1538"⟩, ⟨306, "DU/2005/1538"⟩, ⟨307, "DU/2015/1844"⟩, ⟨308, "DU/2021/680"⟩, ⟨308, "DU/2021/1177"⟩, ⟨308, "DU/2021/1535"⟩, ⟨308, "DU/2021/1598"⟩, ⟨308, "DU/2021/1666"⟩, ⟨308, "DU/2016/996"⟩, ⟨351, "DU/2017/2486"⟩, ⟨352, "DU/2021/1641"⟩, ⟨352, "DU/2018/649"⟩, ⟨353, "DU/2018/1130"⟩, ⟨358, "DU/2019/823"⟩, ⟨359, "DU/2021/680"⟩, ⟨364, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/328"⟩, ⟨203, "DU/2020/1896"⟩, ⟨217, "DU/2020/415"⟩, ⟨218, "DU/2021/102"⟩, ⟨219, "DU/2020/1228"⟩, ⟨220, "DU/2020/1198"⟩, ⟨226, "DU/2021/605"⟩, ⟨229, "DU/2020/1400"⟩, ⟨253, "DU/2021/1983"⟩, ⟨254, "DU/2020/2059"⟩, ⟨257, "DU/2021/1844"⟩, ⟨260, "DU/2018/124"⟩, ⟨271, "DU/2021/1907"⟩, ⟨272, "DU/2020/1208"⟩, ⟨275, "DU/2021/1588"⟩, ⟨282, "DU/2021/140"⟩, ⟨307, "DU/2021/1130"⟩, ⟨308, "DU/2020/842"⟩, ⟨351, "DU/2019/1881"⟩, ⟨352, "DU/2021/994"⟩, ⟨353, "DU/2020/1349"⟩, ⟨358, "DU/2021/1060"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2140

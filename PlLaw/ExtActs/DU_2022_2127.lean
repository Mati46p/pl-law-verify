import PlLaw.Ext

/-! DU/2022/2127: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2127
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2022/1477" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/311" => .obowiazujacy
  | "DU/2023/122" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1436" => .uchylony
  | "DU/2023/1542" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1704" => .uchylony
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1772" => .uchylony
  | "DU/2023/1785" => .obowiazujacy
  | "DU/2023/2424" => .uchylony
  | "DU/2023/2496" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/2805" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1165" => .obowiazujacy
  | "DU/2024/1176" => .uchylony
  | "DU/2024/1207" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1288" => .obowiazujacy
  | "DU/2024/17" => .uchylony
  | "DU/2024/190" => .uchylony
  | "DU/2024/226" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/266" => .uchylony
  | "DU/2024/323" => .uchylony
  | "DU/2024/361" => .uchylony
  | "DU/2024/44" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/633" => .uchylony
  | "DU/2024/695" => .uchylony
  | "DU/2024/725" => .uchylony
  | "DU/2024/769" => .uchylony
  | "DU/2024/794" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/852" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2022/2127"⟩, ⟨1, "DU/2023/1785"⟩, ⟨2, "DU/2023/2760"⟩, ⟨3, "DU/2024/859"⟩, ⟨5, "DU/2023/1785"⟩, ⟨6, "DU/2023/2760"⟩, ⟨7, "DU/2024/859"⟩, ⟨16, "DU/2024/834"⟩, ⟨16, "DU/2024/859"⟩, ⟨16, "DU/1997/348"⟩, ⟨26, "DU/2024/834"⟩, ⟨26, "DU/2024/1222"⟩, ⟨26, "DU/1994/414"⟩, ⟨26, "DU/2021/1177"⟩, ⟨26, "DU/1997/553"⟩, ⟨35, "DU/2024/232"⟩, ⟨35, "DU/2024/854"⟩, ⟨35, "DU/2024/858"⟩, ⟨35, "DU/2024/859"⟩, ⟨35, "DU/2024/863"⟩, ⟨35, "DU/1984/268"⟩, ⟨35, "DU/1991/350"⟩, ⟨36, "DU/2024/858"⟩, ⟨36, "DU/2014/1863"⟩, ⟨37, "DU/2024/858"⟩, ⟨37, "DU/2024/1089"⟩, ⟨37, "DU/2024/1165"⟩, ⟨37, "DU/1997/776"⟩, ⟨45, "DU/1984/268"⟩, ⟨46, "DU/2014/1863"⟩, ⟨47, "DU/1997/776"⟩, ⟨54, "DU/1984/268"⟩, ⟨55, "DU/2014/1863"⟩, ⟨56, "DU/1997/776"⟩, ⟨66, "DU/1984/268"⟩, ⟨67, "DU/2014/1863"⟩, ⟨68, "DU/1997/776"⟩, ⟨74, "DU/1984/268"⟩, ⟨75, "DU/2014/1863"⟩, ⟨76, "DU/1997/776"⟩, ⟨84, "DU/2024/834"⟩, ⟨84, "DU/2024/859"⟩, ⟨84, "DU/2022/2243"⟩, ⟨87, "DU/2023/1597"⟩, ⟨87, "DU/2023/1681"⟩, ⟨87, "DU/2023/1762"⟩, ⟨87, "DU/2024/834"⟩, ⟨87, "DU/2015/478"⟩, ⟨106, "DU/1997/776"⟩, ⟨107, "DU/1997/553"⟩, ⟨109, "DU/2024/467"⟩, ⟨109, "DU/2024/1222"⟩, ⟨109, "DU/2012/1529"⟩, ⟨111, "DU/2023/1234"⟩, ⟨111, "DU/2024/854"⟩, ⟨112, "DU/2023/1234"⟩, ⟨118, "DU/2005/565"⟩, ⟨191, "DU/2015/478"⟩, ⟨194, "DU/2015/478"⟩, ⟨210, "DU/2024/859"⟩, ⟨211, "DU/2015/478"⟩, ⟨215, "DU/2022/311"⟩, ⟨215, "DU/2007/905"⟩, ⟨218, "DU/2024/859"⟩, ⟨219, "DU/1997/553"⟩, ⟨223, "DU/2024/852"⟩, ⟨223, "DU/2004/535"⟩, ⟨224, "DU/2023/1598"⟩, ⟨224, "DU/2023/1723"⟩, ⟨224, "DU/2004/535"⟩, ⟨231, "DU/2024/1288"⟩, ⟨231, "DU/1997/553"⟩, ⟨231, "DU/2022/2127"⟩, ⟨232, "DU/2007/905"⟩, ⟨273, "DU/2024/1222"⟩, ⟨273, "DU/2003/535"⟩, ⟨281, "DU/2020/568"⟩, ⟨287, "DU/2024/232"⟩, ⟨287, "DU/2024/854"⟩, ⟨287, "DU/2024/1222"⟩, ⟨287, "DU/1992/86"⟩, ⟨298, "DU/1960/168"⟩, ⟨302, "DU/2024/1089"⟩, ⟨302, "DU/2008/1459"⟩, ⟨303, "DU/2015/478"⟩, ⟨314, "DU/2022/1477"⟩, ⟨314, "DU/2022/1692"⟩, ⟨315, "DU/2024/1207"⟩, ⟨315, "DU/2022/1692"⟩, ⟨316, "DU/2023/1693"⟩, ⟨316, "DU/2023/2760"⟩, ⟨316, "DU/2024/859"⟩, ⟨316, "DU/2022/1967"⟩, ⟨321, "DU/2024/1222"⟩, ⟨321, "DU/2013/1650"⟩, ⟨323, "DU/2006/1043"⟩, ⟨334, "DU/2024/1222"⟩, ⟨334, "DU/2002/1204"⟩, ⟨337, "DU/2023/1234"⟩, ⟨339, "DU/2008/1459"⟩, ⟨346, "DU/2008/1459"⟩, ⟨353, "DU/2024/858"⟩, ⟨353, "DU/2003/2255"⟩, ⟨354, "DU/2019/1818"⟩, ⟨355, "DU/1960/168"⟩, ⟨381, "DU/2009/1240"⟩, ⟨383, "DU/2009/1240"⟩, ⟨385, "DU/2009/1240"⟩, ⟨389, "DU/2024/834"⟩, ⟨389, "DU/2024/1222"⟩, ⟨389, "DU/2007/590"⟩, ⟨401, "DU/1997/348"⟩, ⟨407, "DU/2024/859"⟩, ⟨408, "DU/2024/859"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1704"⟩, ⟨16, "DU/2024/266"⟩, ⟨26, "DU/2024/725"⟩, ⟨26, "DU/2024/695"⟩, ⟨26, "DU/2024/17"⟩, ⟨35, "DU/2024/1176"⟩, ⟨35, "DU/2024/226"⟩, ⟨36, "DU/2023/2424"⟩, ⟨37, "DU/2024/44"⟩, ⟨84, "DU/2024/190"⟩, ⟨87, "DU/2023/1436"⟩, ⟨109, "DU/2023/1640"⟩, ⟨223, "DU/2024/361"⟩, ⟨224, "DU/2023/1542"⟩, ⟨273, "DU/2024/794"⟩, ⟨287, "DU/2023/2805"⟩, ⟨298, "DU/2024/572"⟩, ⟨302, "DU/2023/2496"⟩, ⟨316, "DU/2023/1772"⟩, ⟨321, "DU/2024/769"⟩, ⟨323, "DU/2024/633"⟩, ⟨334, "DU/2020/344"⟩, ⟨353, "DU/2024/323"⟩, ⟨381, "DU/2023/1270"⟩, ⟨389, "DU/2023/122"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2127

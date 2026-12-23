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
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2022/1477" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1997/348"⟩, ⟨17, "DU/1994/414"⟩, ⟨17, "DU/2021/1177"⟩, ⟨17, "DU/1997/553"⟩, ⟨25, "DU/1984/268"⟩, ⟨25, "DU/1991/350"⟩, ⟨26, "DU/2014/1863"⟩, ⟨27, "DU/1997/776"⟩, ⟨35, "DU/1984/268"⟩, ⟨36, "DU/2014/1863"⟩, ⟨37, "DU/1997/776"⟩, ⟨44, "DU/1984/268"⟩, ⟨45, "DU/2014/1863"⟩, ⟨46, "DU/1997/776"⟩, ⟨56, "DU/1984/268"⟩, ⟨57, "DU/2014/1863"⟩, ⟨58, "DU/1997/776"⟩, ⟨64, "DU/1984/268"⟩, ⟨65, "DU/2014/1863"⟩, ⟨66, "DU/1997/776"⟩, ⟨74, "DU/2022/2243"⟩, ⟨77, "DU/2015/478"⟩, ⟨96, "DU/1997/776"⟩, ⟨99, "DU/2012/1529"⟩, ⟨101, "DU/2023/1234"⟩, ⟨102, "DU/2023/1234"⟩, ⟨108, "DU/2005/565"⟩, ⟨181, "DU/2015/478"⟩, ⟨184, "DU/2015/478"⟩, ⟨200, "DU/2024/859"⟩, ⟨201, "DU/2015/478"⟩, ⟨205, "DU/2007/905"⟩, ⟨208, "DU/2024/859"⟩, ⟨209, "DU/1997/553"⟩, ⟨213, "DU/2004/535"⟩, ⟨214, "DU/2004/535"⟩, ⟨221, "DU/1997/553"⟩, ⟨221, "DU/2022/2127"⟩, ⟨222, "DU/2007/905"⟩, ⟨263, "DU/2003/535"⟩, ⟨271, "DU/2020/568"⟩, ⟨277, "DU/1992/86"⟩, ⟨288, "DU/1960/168"⟩, ⟨291, "DU/2008/1459"⟩, ⟨292, "DU/2015/478"⟩, ⟨303, "DU/2022/1477"⟩, ⟨304, "DU/2022/1692"⟩, ⟨305, "DU/2022/1967"⟩, ⟨310, "DU/2013/1650"⟩, ⟨312, "DU/2006/1043"⟩, ⟨323, "DU/2002/1204"⟩, ⟨326, "DU/2023/1234"⟩, ⟨328, "DU/2008/1459"⟩, ⟨335, "DU/2008/1459"⟩, ⟨342, "DU/2003/2255"⟩, ⟨343, "DU/2019/1818"⟩, ⟨344, "DU/1960/168"⟩, ⟨369, "DU/2009/1240"⟩, ⟨371, "DU/2009/1240"⟩, ⟨373, "DU/2009/1240"⟩, ⟨377, "DU/2007/590"⟩, ⟨388, "DU/1997/348"⟩, ⟨391, "DU/2024/859"⟩, ⟨392, "DU/2024/859"⟩, ⟨408, "DU/2022/2243"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2127

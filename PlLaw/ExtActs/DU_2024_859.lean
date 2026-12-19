import PlLaw.Ext

/-! DU/2024/859: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_859
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2376" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/553" => .obowiazujacy
  | "DU/2024/1831" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/290" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨1, "DU/2022/2687"⟩, ⟨1, "DU/2024/859"⟩, ⟨2, "DU/2022/2127"⟩, ⟨2, "DU/2024/859"⟩, ⟨4, "DU/1991/350"⟩, ⟨5, "DU/2022/2687"⟩, ⟨5, "DU/2024/859"⟩, ⟨6, "DU/2022/2687"⟩, ⟨6, "DU/2024/859"⟩, ⟨7, "DU/1997/348"⟩, ⟨10, "DU/2004/593"⟩, ⟨10, "DU/2024/859"⟩, ⟨11, "DU/2007/343"⟩, ⟨17, "DU/2018/2538"⟩, ⟨18, "DU/2019/1532"⟩, ⟨18, "DU/2022/2687"⟩, ⟨19, "DU/2019/1622"⟩, ⟨19, "DU/2023/1429"⟩, ⟨19, "DU/2024/859"⟩, ⟨20, "DU/2020/568"⟩, ⟨23, "DU/2021/2376"⟩, ⟨24, "DU/2022/1"⟩, ⟨33, "DU/2022/1692"⟩, ⟨36, "DU/2022/1967"⟩, ⟨91, "DU/2022/2127"⟩, ⟨117, "DU/2022/2243"⟩, ⟨123, "DU/1997/348"⟩, ⟨139, "DU/2022/2127"⟩, ⟨180, "DU/2022/2687"⟩, ⟨240, "DU/2023/553"⟩, ⟨241, "DU/2023/1681"⟩, ⟨248, "DU/2023/1762"⟩, ⟨251, "DU/2024/1831"⟩, ⟨251, "DU/2025/290"⟩, ⟨251, "DU/2024/859"⟩, ⟨254, "DU/2003/2255"⟩, ⟨262, "DU/2013/1650"⟩, ⟨264, "DU/2006/1043"⟩, ⟨270, "DU/2008/1459"⟩, ⟨279, "DU/2002/1204"⟩, ⟨297, "DU/1997/553"⟩, ⟨299, "DU/2023/1234"⟩, ⟨300, "DU/2023/1234"⟩, ⟨302, "DU/2008/1459"⟩, ⟨304, "DU/1996/622"⟩, ⟨306, "DU/2003/2255"⟩, ⟨307, "DU/2016/195"⟩, ⟨308, "DU/2022/1"⟩, ⟨309, "DU/2001/734"⟩, ⟨310, "DU/2022/2127"⟩, ⟨311, "DU/2010/1427"⟩, ⟨312, "DU/2001/627"⟩, ⟨313, "DU/2019/1818"⟩, ⟨325, "DU/2003/2255"⟩, ⟨343, "DU/2018/9"⟩, ⟨344, "DU/2018/9"⟩, ⟨355, "DU/2007/905"⟩, ⟨371, "DU/2004/1291"⟩, ⟨417, "DU/2025/290"⟩, ⟨423, "DU/1997/553"⟩, ⟨423, "DU/2024/859"⟩, ⟨426, "DU/2012/1529"⟩, ⟨426, "DU/2020/2320"⟩, ⟨427, "DU/2002/1204"⟩, ⟨454, "DU/2022/1967"⟩, ⟨455, "DU/2022/2127"⟩, ⟨456, "DU/2022/2243"⟩, ⟨457, "DU/2018/2538"⟩, ⟨458, "DU/2022/2687"⟩, ⟨459, "DU/2024/1831"⟩, ⟨460, "DU/2020/568"⟩, ⟨461, "DU/2022/1692"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_859

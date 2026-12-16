import PlLaw.Ext

/-! DU/2024/859: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_859
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/553" => .obowiazujacy
  | "DU/2024/1831" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/290" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/553"⟩, ⟨1, "DU/2023/1681"⟩, ⟨8, "DU/2023/1762"⟩, ⟨11, "DU/2024/1831"⟩, ⟨11, "DU/2025/290"⟩, ⟨11, "DU/2024/859"⟩, ⟨14, "DU/2003/2255"⟩, ⟨22, "DU/2013/1650"⟩, ⟨24, "DU/2006/1043"⟩, ⟨30, "DU/2008/1459"⟩, ⟨39, "DU/2002/1204"⟩, ⟨57, "DU/1997/553"⟩, ⟨59, "DU/2023/1234"⟩, ⟨60, "DU/2023/1234"⟩, ⟨62, "DU/2008/1459"⟩, ⟨64, "DU/1996/622"⟩, ⟨66, "DU/2003/2255"⟩, ⟨67, "DU/2016/195"⟩, ⟨68, "DU/2022/1"⟩, ⟨69, "DU/2001/734"⟩, ⟨70, "DU/2022/2127"⟩, ⟨71, "DU/2010/1427"⟩, ⟨72, "DU/2001/627"⟩, ⟨73, "DU/2019/1818"⟩, ⟨85, "DU/2003/2255"⟩, ⟨103, "DU/2018/9"⟩, ⟨104, "DU/2018/9"⟩, ⟨115, "DU/2007/905"⟩, ⟨131, "DU/2004/1291"⟩, ⟨177, "DU/2025/290"⟩, ⟨183, "DU/1997/553"⟩, ⟨183, "DU/2024/859"⟩, ⟨186, "DU/2012/1529"⟩, ⟨186, "DU/2020/2320"⟩, ⟨187, "DU/2002/1204"⟩, ⟨214, "DU/2022/1967"⟩, ⟨215, "DU/2022/2127"⟩, ⟨216, "DU/2022/2243"⟩, ⟨217, "DU/2018/2538"⟩, ⟨218, "DU/2022/2687"⟩, ⟨219, "DU/2024/1831"⟩, ⟨220, "DU/2020/568"⟩, ⟨221, "DU/2022/1692"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_859

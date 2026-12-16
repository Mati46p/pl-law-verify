import PlLaw.Ext

/-! DU/2022/1692: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1692
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1477" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2025" => .obowiazujacy
  | "DU/2022/270" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1335" => .obowiazujacy
  | "DU/2023/1630" => .uchylony
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1772" => .uchylony
  | "DU/2023/2488" => .uchylony
  | "DU/2023/2496" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/167" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/266" => .uchylony
  | "DU/2024/275" => .uchylony
  | "DU/2024/291" => .obowiazujacy
  | "DU/2024/321" => .uchylony
  | "DU/2024/323" => .uchylony
  | "DU/2024/399" => .uchylony
  | "DU/2024/421" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/633" => .uchylony
  | "DU/2024/736" => .uchylony
  | "DU/2024/769" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | "DU/2024/953" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/859"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2022/1692"⟩, ⟨1, "DU/2024/859"⟩, ⟨4, "DU/2024/1089"⟩, ⟨4, "DU/2008/1459"⟩, ⟨12, "DU/2008/1459"⟩, ⟨15, "DU/2022/1477"⟩, ⟨15, "DU/2022/1692"⟩, ⟨16, "DU/2023/1693"⟩, ⟨16, "DU/2023/2760"⟩, ⟨16, "DU/2024/859"⟩, ⟨16, "DU/2022/1967"⟩, ⟨21, "DU/2013/1650"⟩, ⟨23, "DU/2006/1043"⟩, ⟨29, "DU/2002/1204"⟩, ⟨31, "DU/2023/1234"⟩, ⟨31, "DU/2024/854"⟩, ⟨32, "DU/2023/1234"⟩, ⟨33, "DU/2008/1459"⟩, ⟨35, "DU/1996/622"⟩, ⟨37, "DU/2024/858"⟩, ⟨37, "DU/2003/2255"⟩, ⟨38, "DU/2024/858"⟩, ⟨38, "DU/2016/195"⟩, ⟨39, "DU/2022/1"⟩, ⟨40, "DU/2023/1335"⟩, ⟨40, "DU/2001/734"⟩, ⟨41, "DU/2024/854"⟩, ⟨41, "DU/2010/1427"⟩, ⟨46, "DU/2008/1459"⟩, ⟨47, "DU/2008/1459"⟩, ⟨53, "DU/2003/2255"⟩, ⟨54, "DU/2019/1818"⟩, ⟨55, "DU/1960/168"⟩, ⟨57, "DU/1991/351"⟩, ⟨60, "DU/2020/568"⟩, ⟨68, "DU/2020/568"⟩, ⟨73, "DU/2020/568"⟩, ⟨76, "DU/2020/568"⟩, ⟨86, "DU/2024/834"⟩, ⟨86, "DU/2024/859"⟩, ⟨86, "DU/1997/348"⟩, ⟨87, "DU/2024/879"⟩, ⟨87, "DU/2024/232"⟩, ⟨87, "DU/2024/834"⟩, ⟨87, "DU/2024/854"⟩, ⟨87, "DU/2024/858"⟩, ⟨87, "DU/2024/1089"⟩, ⟨87, "DU/1997/939"⟩, ⟨87, "DU/2022/583"⟩, ⟨89, "DU/2024/291"⟩, ⟨89, "DU/1997/484"⟩, ⟨95, "DU/1994/627"⟩, ⟨98, "DU/2022/2025"⟩, ⟨98, "DU/1997/938"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1630"⟩, ⟨4, "DU/2023/2496"⟩, ⟨16, "DU/2023/1772"⟩, ⟨21, "DU/2024/769"⟩, ⟨23, "DU/2024/633"⟩, ⟨29, "DU/2020/344"⟩, ⟨35, "DU/2024/399"⟩, ⟨37, "DU/2024/323"⟩, ⟨38, "DU/2024/421"⟩, ⟨39, "DU/2024/953"⟩, ⟨41, "DU/2024/736"⟩, ⟨55, "DU/2024/572"⟩, ⟨57, "DU/2024/275"⟩, ⟨86, "DU/2024/266"⟩, ⟨87, "DU/2023/2488"⟩, ⟨87, "DU/2024/167"⟩, ⟨95, "DU/2024/321"⟩, ⟨98, "DU/2022/270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1692

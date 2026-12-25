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
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1477" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2008/1459"⟩, ⟨10, "DU/2008/1459"⟩, ⟨13, "DU/2022/1477"⟩, ⟨14, "DU/2022/1967"⟩, ⟨19, "DU/2013/1650"⟩, ⟨21, "DU/2006/1043"⟩, ⟨27, "DU/2002/1204"⟩, ⟨29, "DU/2023/1234"⟩, ⟨30, "DU/2023/1234"⟩, ⟨31, "DU/2008/1459"⟩, ⟨33, "DU/1996/622"⟩, ⟨35, "DU/2003/2255"⟩, ⟨36, "DU/2016/195"⟩, ⟨37, "DU/2022/1"⟩, ⟨38, "DU/2001/734"⟩, ⟨39, "DU/2010/1427"⟩, ⟨44, "DU/2008/1459"⟩, ⟨45, "DU/2008/1459"⟩, ⟨51, "DU/2003/2255"⟩, ⟨52, "DU/2019/1818"⟩, ⟨53, "DU/1960/168"⟩, ⟨55, "DU/1991/351"⟩, ⟨58, "DU/2020/568"⟩, ⟨66, "DU/2020/568"⟩, ⟨71, "DU/2020/568"⟩, ⟨74, "DU/2020/568"⟩, ⟨84, "DU/1997/348"⟩, ⟨85, "DU/1997/939"⟩, ⟨85, "DU/2022/583"⟩, ⟨87, "DU/1997/484"⟩, ⟨93, "DU/1994/627"⟩, ⟨112, "DU/1997/938"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1692

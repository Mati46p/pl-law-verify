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
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2003/2255"⟩, ⟨10, "DU/2013/1650"⟩, ⟨12, "DU/2006/1043"⟩, ⟨18, "DU/2008/1459"⟩, ⟨27, "DU/2002/1204"⟩, ⟨28, "DU/2012/1529"⟩, ⟨45, "DU/1997/553"⟩, ⟨47, "DU/2023/1234"⟩, ⟨48, "DU/2023/1234"⟩, ⟨50, "DU/2008/1459"⟩, ⟨52, "DU/1996/622"⟩, ⟨54, "DU/2003/2255"⟩, ⟨55, "DU/2016/195"⟩, ⟨56, "DU/2022/1"⟩, ⟨57, "DU/2001/734"⟩, ⟨58, "DU/2022/2127"⟩, ⟨59, "DU/2010/1427"⟩, ⟨60, "DU/2001/627"⟩, ⟨61, "DU/2019/1818"⟩, ⟨73, "DU/2003/2255"⟩, ⟨111, "DU/2018/9"⟩, ⟨112, "DU/2018/9"⟩, ⟨123, "DU/2007/905"⟩, ⟨137, "DU/2004/1291"⟩, ⟨187, "DU/1997/553"⟩, ⟨187, "DU/2024/859"⟩, ⟨190, "DU/2012/1529"⟩, ⟨190, "DU/2020/2320"⟩, ⟨191, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_859

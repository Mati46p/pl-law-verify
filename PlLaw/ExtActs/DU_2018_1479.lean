import PlLaw.Ext

/-! DU/2018/1479: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1479
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/1340" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/335"⟩, ⟨60, "DU/1991/444"⟩, ⟨63, "DU/1997/602"⟩, ⟨64, "DU/2001/627"⟩, ⟨79, "DU/2005/202"⟩, ⟨80, "DU/2007/859"⟩, ⟨81, "DU/2008/1227"⟩, ⟨86, "DU/2009/666"⟩, ⟨89, "DU/2013/21"⟩, ⟨94, "DU/2013/888"⟩, ⟨95, "DU/2015/881"⟩, ⟨98, "DU/2015/1688"⟩, ⟨101, "DU/2016/1340"⟩, ⟨102, "DU/2017/1566"⟩, ⟨109, "DU/2018/646"⟩, ⟨129, "DU/2008/1505"⟩, ⟨132, "DU/2003/844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1479

import PlLaw.Ext

/-! DU/2016/1311: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1311
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/685" => .uchylony
  | "DU/2003/595" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2012/572" => .uchylony
  | "DU/2014/1026" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/1620" => .uchylony
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/1767" => .obowiazujacy
  | "DU/2015/249" => .obowiazujacy
  | "DU/2015/357" => .obowiazujacy
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/35" => .obowiazujacy
  | "DU/2016/371" => .uchylony
  | "DU/2016/572" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/668" => .obowiazujacy
  | "DU/2016/882" => .uchylony
  | "DU/2016/908" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨95, "DU/2014/1198"⟩, ⟨95, "DU/2016/615"⟩, ⟨109, "DU/2015/249"⟩, ⟨109, "DU/2015/1268"⟩, ⟨109, "DU/2016/1020"⟩, ⟨122, "DU/2016/1079"⟩, ⟨122, "DU/2010/618"⟩, ⟨125, "DU/2010/619"⟩, ⟨126, "DU/2014/1198"⟩, ⟨126, "DU/2015/357"⟩, ⟨126, "DU/2016/35"⟩, ⟨126, "DU/2016/668"⟩, ⟨126, "DU/2016/908"⟩, ⟨127, "DU/2015/1767"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/572"⟩, ⟨0, "DU/2005/1365"⟩, ⟨95, "DU/2014/1026"⟩, ⟨95, "DU/1998/685"⟩, ⟨100, "DU/2016/882"⟩, ⟨100, "DU/2003/595"⟩, ⟨109, "DU/2014/1620"⟩, ⟨109, "DU/2010/615"⟩, ⟨122, "DU/2016/371"⟩, ⟨125, "DU/2016/572"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1311

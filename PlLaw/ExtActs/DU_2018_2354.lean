import PlLaw.Ext

/-! DU/2018/2354: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2354
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/147" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2012/362" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/2409" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1947"⟩, ⟨189, "DU/1982/147"⟩, ⟨190, "DU/1995/702"⟩, ⟨196, "DU/1997/776"⟩, ⟨197, "DU/1997/926"⟩, ⟨203, "DU/1997/939"⟩, ⟨206, "DU/1999/930"⟩, ⟨210, "DU/2001/44"⟩, ⟨211, "DU/2003/2255"⟩, ⟨212, "DU/2004/535"⟩, ⟨219, "DU/2004/593"⟩, ⟨221, "DU/2007/1170"⟩, ⟨222, "DU/2007/1378"⟩, ⟨223, "DU/2009/11"⟩, ⟨224, "DU/2009/1240"⟩, ⟨225, "DU/2009/1540"⟩, ⟨233, "DU/2016/195"⟩, ⟨234, "DU/2016/1948"⟩, ⟨241, "DU/2017/2409"⟩, ⟨245, "DU/2018/1039"⟩, ⟨259, "DU/2012/362"⟩, ⟨260, "DU/2009/11"⟩, ⟨268, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨220, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2354

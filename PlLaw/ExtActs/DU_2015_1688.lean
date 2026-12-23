import PlLaw.Ext

/-! DU/2015/1688: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1688
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/1495" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2011/1060" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2019/125"⟩, ⟨23, "DU/2013/21"⟩, ⟨25, "DU/2013/21"⟩, ⟨30, "DU/2013/21"⟩, ⟨32, "DU/2013/21"⟩, ⟨34, "DU/2018/646"⟩, ⟨57, "DU/2013/21"⟩, ⟨71, "DU/2002/1360"⟩, ⟨112, "DU/2004/1291"⟩, ⟨116, "DU/2013/21"⟩, ⟨121, "DU/1997/926"⟩, ⟨131, "DU/2005/565"⟩, ⟨177, "DU/2013/21"⟩, ⟨227, "DU/2013/21"⟩, ⟨228, "DU/2013/21"⟩, ⟨236, "DU/2003/717"⟩, ⟨238, "DU/1996/622"⟩, ⟨241, "DU/2013/21"⟩, ⟨245, "DU/2003/717"⟩, ⟨247, "DU/2013/21"⟩, ⟨263, "DU/2013/21"⟩, ⟨298, "DU/2015/881"⟩, ⟨308, "DU/2009/666"⟩, ⟨321, "DU/2013/21"⟩, ⟨323, "DU/2013/21"⟩, ⟨334, "DU/2013/21"⟩, ⟨346, "DU/2013/21"⟩, ⟨357, "DU/2013/21"⟩, ⟨380, "DU/1997/926"⟩, ⟨413, "DU/2013/21"⟩, ⟨453, "DU/2004/1291"⟩, ⟨468, "DU/1997/926"⟩, ⟨508, "DU/2007/859"⟩, ⟨516, "DU/2013/21"⟩, ⟨524, "DU/2013/21"⟩, ⟨528, "DU/2001/25"⟩, ⟨580, "DU/2009/666"⟩, ⟨604, "DU/1997/926"⟩, ⟨606, "DU/2013/21"⟩, ⟨611, "DU/2001/1148"⟩, ⟨674, "DU/2011/1060"⟩, ⟨702, "DU/1960/168"⟩, ⟨756, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨771, "DU/2005/1495"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1688

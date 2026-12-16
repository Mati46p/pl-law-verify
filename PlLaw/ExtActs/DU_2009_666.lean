import PlLaw.Ext

/-! DU/2009/666: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_666
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/1495" => .uchylony
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/2004/1291"⟩, ⟨30, "DU/2013/21"⟩, ⟨31, "DU/2013/21"⟩, ⟨39, "DU/2013/21"⟩, ⟨50, "DU/2018/646"⟩, ⟨54, "DU/2015/1688"⟩, ⟨71, "DU/2013/21"⟩, ⟨145, "DU/2013/21"⟩, ⟨146, "DU/2013/21"⟩, ⟨179, "DU/2013/21"⟩, ⟨184, "DU/2013/21"⟩, ⟨195, "DU/2013/21"⟩, ⟨213, "DU/2013/21"⟩, ⟨217, "DU/1997/926"⟩, ⟨230, "DU/2013/21"⟩, ⟨236, "DU/1997/926"⟩, ⟨249, "DU/2003/717"⟩, ⟨264, "DU/2013/21"⟩, ⟨265, "DU/2013/21"⟩, ⟨266, "DU/1994/414"⟩, ⟨267, "DU/2013/21"⟩, ⟨287, "DU/1997/926"⟩, ⟨293, "DU/2013/21"⟩, ⟨298, "DU/2013/21"⟩, ⟨299, "DU/2015/1688"⟩, ⟨303, "DU/2013/21"⟩, ⟨326, "DU/2001/627"⟩, ⟨334, "DU/2013/21"⟩, ⟨335, "DU/2013/21"⟩, ⟨351, "DU/2013/21"⟩, ⟨370, "DU/2013/21"⟩, ⟨371, "DU/2013/21"⟩, ⟨419, "DU/2018/646"⟩, ⟨422, "DU/2013/21"⟩, ⟨495, "DU/1997/926"⟩, ⟨525, "DU/2009/666"⟩, ⟨537, "DU/2024/1635"⟩, ⟨539, "DU/2001/639"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨540, "DU/2005/1495"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_666

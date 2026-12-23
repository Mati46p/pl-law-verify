import PlLaw.Ext

/-! DU/2013/888: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_888
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/638" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2013/21"⟩, ⟨47, "DU/2004/1291"⟩, ⟨52, "DU/2013/21"⟩, ⟨81, "DU/2013/21"⟩, ⟨85, "DU/2003/717"⟩, ⟨86, "DU/2018/646"⟩, ⟨91, "DU/2001/639"⟩, ⟨122, "DU/2001/508"⟩, ⟨133, "DU/2001/1381"⟩, ⟨133, "DU/2022/974"⟩, ⟨150, "DU/2013/21"⟩, ⟨176, "DU/2016/542"⟩, ⟨177, "DU/2016/542"⟩, ⟨199, "DU/2013/21"⟩, ⟨200, "DU/2013/21"⟩, ⟨232, "DU/2013/21"⟩, ⟨243, "DU/2013/21"⟩, ⟨246, "DU/2013/21"⟩, ⟨259, "DU/2013/21"⟩, ⟨304, "DU/2013/21"⟩, ⟨307, "DU/2013/21"⟩, ⟨308, "DU/2013/21"⟩, ⟨309, "DU/2013/21"⟩, ⟨335, "DU/2013/21"⟩, ⟨336, "DU/2013/21"⟩, ⟨385, "DU/2001/639"⟩, ⟨403, "DU/2013/21"⟩, ⟨433, "DU/1997/926"⟩, ⟨449, "DU/1997/926"⟩, ⟨465, "DU/2002/1661"⟩, ⟨544, "DU/2002/1661"⟩, ⟨547, "DU/1997/553"⟩, ⟨595, "DU/2013/21"⟩, ⟨600, "DU/2013/21"⟩, ⟨643, "DU/2013/21"⟩, ⟨647, "DU/2013/21"⟩, ⟨648, "DU/2013/21"⟩, ⟨649, "DU/2013/21"⟩, ⟨650, "DU/2013/21"⟩, ⟨653, "DU/2013/21"⟩, ⟨665, "DU/2013/21"⟩, ⟨682, "DU/2005/565"⟩, ⟨683, "DU/2013/21"⟩, ⟨695, "DU/2013/21"⟩, ⟨697, "DU/2013/21"⟩, ⟨710, "DU/2001/25"⟩, ⟨711, "DU/1960/168"⟩, ⟨796, "DU/1997/926"⟩, ⟨806, "DU/2001/1148"⟩, ⟨839, "DU/2013/21"⟩, ⟨841, "DU/2013/21"⟩, ⟨842, "DU/2013/21"⟩, ⟨843, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨851, "DU/2001/638"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_888

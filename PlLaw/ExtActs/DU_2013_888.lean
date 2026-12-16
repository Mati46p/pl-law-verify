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
  | "DU/2013/888" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2025/1812" => .obowiazujacy
  | "DU/2026/174" => .obowiazujacy
  | "DU/2026/176" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2013/21"⟩, ⟨49, "DU/2004/1291"⟩, ⟨54, "DU/2013/21"⟩, ⟨82, "DU/2013/21"⟩, ⟨86, "DU/2003/717"⟩, ⟨87, "DU/2018/646"⟩, ⟨92, "DU/2001/639"⟩, ⟨123, "DU/2001/508"⟩, ⟨135, "DU/2001/1381"⟩, ⟨135, "DU/2022/974"⟩, ⟨153, "DU/2013/21"⟩, ⟨180, "DU/2016/542"⟩, ⟨181, "DU/2016/542"⟩, ⟨203, "DU/2013/21"⟩, ⟨204, "DU/2013/21"⟩, ⟨237, "DU/2013/21"⟩, ⟨248, "DU/2013/21"⟩, ⟨251, "DU/2013/21"⟩, ⟨262, "DU/2013/21"⟩, ⟨308, "DU/2013/21"⟩, ⟨311, "DU/2013/21"⟩, ⟨312, "DU/2013/21"⟩, ⟨313, "DU/2013/21"⟩, ⟨341, "DU/2013/21"⟩, ⟨342, "DU/2013/21"⟩, ⟨392, "DU/2001/639"⟩, ⟨410, "DU/2013/21"⟩, ⟨440, "DU/1997/926"⟩, ⟨456, "DU/1997/926"⟩, ⟨472, "DU/2002/1661"⟩, ⟨548, "DU/2002/1661"⟩, ⟨551, "DU/1997/553"⟩, ⟨601, "DU/2013/21"⟩, ⟨606, "DU/2013/21"⟩, ⟨649, "DU/2013/21"⟩, ⟨653, "DU/2013/21"⟩, ⟨654, "DU/2013/21"⟩, ⟨655, "DU/2013/21"⟩, ⟨656, "DU/2013/21"⟩, ⟨659, "DU/2013/21"⟩, ⟨672, "DU/2013/21"⟩, ⟨690, "DU/2005/565"⟩, ⟨691, "DU/2013/21"⟩, ⟨703, "DU/2013/21"⟩, ⟨704, "DU/2013/21"⟩, ⟨717, "DU/2001/25"⟩, ⟨718, "DU/1960/168"⟩, ⟨805, "DU/1997/926"⟩, ⟨817, "DU/2001/1148"⟩, ⟨840, "DU/2013/21"⟩, ⟨842, "DU/2013/21"⟩, ⟨843, "DU/2013/21"⟩, ⟨844, "DU/2013/21"⟩, ⟨855, "DU/2013/888"⟩, ⟨855, "DU/2001/1381"⟩, ⟨869, "DU/2026/174"⟩, ⟨873, "DU/2026/176"⟩, ⟨879, "DU/2025/1812"⟩, ⟨881, "DU/2001/639"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨852, "DU/2001/638"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_888

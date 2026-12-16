import PlLaw.Ext

/-! DU/2012/1342: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1342
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨1, "DU/1991/24"⟩, ⟨2, "DU/1991/350"⟩, ⟨4, "DU/1964/93"⟩, ⟨13, "DU/2006/1353"⟩, ⟨14, "DU/1992/86"⟩, ⟨15, "DU/2006/1353"⟩, ⟨17, "DU/1964/93"⟩, ⟨26, "DU/1994/591"⟩, ⟨27, "DU/1997/926"⟩, ⟨34, "DU/1998/887"⟩, ⟨35, "DU/2000/1037"⟩, ⟨37, "DU/1994/591"⟩, ⟨38, "DU/2001/627"⟩, ⟨47, "DU/2001/1381"⟩, ⟨50, "DU/2004/535"⟩, ⟨84, "DU/2004/2135"⟩, ⟨85, "DU/2006/1121"⟩, ⟨86, "DU/2008/1459"⟩, ⟨87, "DU/2009/11"⟩, ⟨90, "DU/1997/926"⟩, ⟨92, "DU/1997/926"⟩, ⟨94, "DU/1997/926"⟩, ⟨95, "DU/1997/926"⟩, ⟨96, "DU/1997/926"⟩, ⟨98, "DU/1997/926"⟩, ⟨99, "DU/1997/926"⟩, ⟨105, "DU/1997/926"⟩, ⟨106, "DU/2009/100"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1342

import PlLaw.Ext

/-! DU/2005/728: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_728
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/34"⟩, ⟨31, "DU/1998/1118"⟩, ⟨32, "DU/1997/776"⟩, ⟨33, "DU/1991/24"⟩, ⟨40, "DU/2004/593"⟩, ⟨41, "DU/2003/2255"⟩, ⟨41, "DU/2025/620"⟩, ⟨41, "DU/2004/1252"⟩, ⟨42, "DU/2004/1252"⟩, ⟨45, "DU/2014/567"⟩, ⟨47, "DU/2012/1529"⟩, ⟨56, "DU/2012/1529"⟩, ⟨63, "DU/2012/1529"⟩, ⟨67, "DU/2012/1529"⟩, ⟨72, "DU/2012/1529"⟩, ⟨73, "DU/2010/1427"⟩, ⟨76, "DU/1997/926"⟩, ⟨92, "DU/2012/1529"⟩, ⟨100, "DU/2012/1529"⟩, ⟨122, "DU/2009/1240"⟩, ⟨146, "DU/2009/1240"⟩, ⟨154, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_728

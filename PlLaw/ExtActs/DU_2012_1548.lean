import PlLaw.Ext

/-! DU/2012/1548: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1548
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/2255"⟩, ⟨4, "DU/1964/59"⟩, ⟨23, "DU/1998/887"⟩, ⟨30, "DU/1998/1118"⟩, ⟨31, "DU/2004/593"⟩, ⟨35, "DU/2004/2135"⟩, ⟨53, "DU/2005/728"⟩, ⟨54, "DU/2007/1378"⟩, ⟨55, "DU/2003/2255"⟩, ⟨59, "DU/2009/1240"⟩, ⟨60, "DU/2009/1241"⟩, ⟨75, "DU/1998/887"⟩, ⟨75, "DU/2005/728"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨32, "DU/2004/1001"⟩, ⟨58, "DU/1997/883"⟩, ⟨75, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1548

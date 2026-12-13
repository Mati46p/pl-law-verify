import PlLaw.Ext

/-! DU/2012/1548: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1548
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | "DU/2006/992" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1362" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2012/1228" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/2255"⟩, ⟨25, "DU/1998/887"⟩, ⟨32, "DU/1998/1118"⟩, ⟨33, "DU/2004/593"⟩, ⟨37, "DU/2004/2135"⟩, ⟨49, "DU/2005/728"⟩, ⟨50, "DU/2007/1378"⟩, ⟨55, "DU/2009/1240"⟩, ⟨56, "DU/2009/1241"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/992"⟩, ⟨25, "DU/2009/1585"⟩, ⟨32, "DU/2009/1227"⟩, ⟨33, "DU/2009/1362"⟩, ⟨34, "DU/2008/415"⟩, ⟨34, "DU/2004/1001"⟩, ⟨37, "DU/2008/1027"⟩, ⟨50, "DU/2012/1228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1548

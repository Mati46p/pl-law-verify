import PlLaw.Ext

/-! DU/2007/560: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_560
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/163" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2006/1163" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1658"⟩, ⟨0, "DU/2007/427"⟩, ⟨98, "DU/1997/163"⟩, ⟨98, "DU/2002/1271"⟩, ⟨99, "DU/1999/1255"⟩, ⟨103, "DU/2005/1398"⟩, ⟨103, "DU/2006/876"⟩, ⟨103, "DU/2007/123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/1163"⟩, ⟨0, "DU/2006/1217"⟩, ⟨0, "DU/2004/177"⟩, ⟨100, "DU/2005/2104"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_560

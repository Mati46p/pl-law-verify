import PlLaw.Ext

/-! DU/2010/1385: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1385
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/398" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2004/219" => .uchylony
  | "DU/2007/1360" => .uchylony
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/292" => .uchylony
  | "DU/2009/1323" => .uchylony
  | "DU/2009/999" => .obowiazujacy
  | "DU/2010/1327" => .uchylony
  | "DU/2010/467" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1056"⟩, ⟨0, "DU/2009/999"⟩, ⟨20, "DU/2009/432"⟩, ⟨20, "DU/2000/580"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/1360"⟩, ⟨0, "DU/2001/499"⟩, ⟨13, "DU/2010/467"⟩, ⟨13, "DU/2010/1327"⟩, ⟨13, "DU/1990/398"⟩, ⟨20, "DU/2008/292"⟩, ⟨20, "DU/2009/1323"⟩, ⟨26, "DU/2004/219"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1385

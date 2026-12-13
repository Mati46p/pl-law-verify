import PlLaw.Ext

/-! DU/2010/1497: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1497
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2005/1954" => .uchylony
  | "DU/2008/292" => .uchylony
  | "DU/2009/1323" => .uchylony
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1385" => .obowiazujacy
  | "DU/2010/153" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/1966/151"⟩, ⟨22, "DU/2009/432"⟩, ⟨22, "DU/2010/1385"⟩, ⟨22, "DU/2000/580"⟩, ⟨23, "DU/2010/1131"⟩, ⟨23, "DU/2010/1228"⟩, ⟨23, "DU/2001/1189"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/926"⟩, ⟨0, "DU/1997/883"⟩, ⟨19, "DU/2005/1954"⟩, ⟨22, "DU/2008/292"⟩, ⟨22, "DU/2009/1323"⟩, ⟨23, "DU/2010/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1497

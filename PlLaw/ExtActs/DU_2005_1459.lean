import PlLaw.Ext

/-! DU/2005/1459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1945/279" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/781" => .uchylony
  | "DU/2001/1209" => .uchylony
  | "DU/2001/1299" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/24" => .uchylony
  | "DU/2003/592" => .obowiazujacy
  | "DU/2004/2128" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2004/2782" => .obowiazujacy
  | "DU/2005/1087" => .obowiazujacy
  | "DU/2005/1420" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1964/93"⟩, ⟨8, "DU/1964/93"⟩, ⟨17, "DU/2004/2782"⟩, ⟨17, "DU/2005/1087"⟩, ⟨17, "DU/1997/741"⟩, ⟨21, "DU/1997/741"⟩, ⟨22, "DU/1997/741"⟩, ⟨23, "DU/1997/741"⟩, ⟨26, "DU/1945/279"⟩, ⟨27, "DU/1991/464"⟩, ⟨30, "DU/2004/2782"⟩, ⟨30, "DU/2005/1087"⟩, ⟨30, "DU/1997/741"⟩, ⟨34, "DU/2003/592"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2004/2603"⟩, ⟨17, "DU/2005/1420"⟩, ⟨27, "DU/2004/2128"⟩, ⟨30, "DU/2004/2603"⟩, ⟨30, "DU/2005/1420"⟩, ⟨33, "DU/2001/1299"⟩, ⟨33, "DU/2002/984"⟩, ⟨33, "DU/1997/781"⟩, ⟨34, "DU/2001/1209"⟩, ⟨34, "DU/2002/984"⟩, ⟨34, "DU/2003/24"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1459

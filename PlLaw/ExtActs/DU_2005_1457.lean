import PlLaw.Ext

/-! DU/2005/1457: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1457
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1591" => .uchylony
  | "DU/2002/1089" => .obowiazujacy
  | "DU/2002/1806" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/1547" => .uchylony
  | "DU/2004/1055" => .obowiazujacy
  | "DU/2004/1760" => .obowiazujacy
  | "DU/2004/219" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/95"⟩, ⟨3, "DU/2004/1055"⟩, ⟨3, "DU/2004/1760"⟩, ⟨4, "DU/2000/985"⟩, ⟨5, "DU/2002/1089"⟩, ⟨5, "DU/2002/1806"⟩, ⟨5, "DU/2004/1055"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1591"⟩, ⟨3, "DU/2003/1547"⟩, ⟨3, "DU/2004/219"⟩, ⟨3, "DU/1998/602"⟩, ⟨5, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1457

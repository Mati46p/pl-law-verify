import PlLaw.Ext

/-! DU/2010/404: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_404
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2002/1955" => .obowiazujacy
  | "DU/2005/1108" => .uchylony
  | "DU/2005/2258" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1223" => .uchylony
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1316" => .obowiazujacy
  | "DU/2010/278" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2009/1241"⟩, ⟨1, "DU/2009/1316"⟩, ⟨1, "DU/2007/590"⟩, ⟨1, "DU/1994/591"⟩, ⟨26, "DU/1960/168"⟩, ⟨27, "DU/2002/1955"⟩, ⟨46, "DU/2007/590"⟩, ⟨67, "DU/2005/2258"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2009/1223"⟩, ⟨1, "DU/2010/278"⟩, ⟨26, "DU/2000/1071"⟩, ⟨67, "DU/2005/1108"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_404

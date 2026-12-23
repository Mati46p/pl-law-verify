import PlLaw.Ext

/-! DU/2015/357: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_357
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2009/458" => .obowiazujacy
  | "DU/2011/1206" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2013/827" => .obowiazujacy
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/7" => .obowiazujacy
  | "DU/2014/811" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨168, "DU/1982/19"⟩, ⟨190, "DU/2009/458"⟩, ⟨191, "DU/2011/814"⟩, ⟨209, "DU/2013/827"⟩, ⟨217, "DU/2014/7"⟩, ⟨227, "DU/2014/811"⟩, ⟨229, "DU/2014/1198"⟩, ⟨298, "DU/2011/1206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨185, "DU/2004/1001"⟩, ⟨186, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_357

import PlLaw.Ext

/-! DU/2013/423: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_423
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/1800" => .uchylony
  | "DU/2006/1402" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/712" => .uchylony
  | "DU/2010/1704" => .obowiazujacy
  | "DU/2010/312" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨82, "DU/2010/312"⟩, ⟨82, "DU/2010/1704"⟩, ⟨132, "DU/2006/1658"⟩, ⟨133, "DU/2006/1658"⟩, ⟨134, "DU/2006/1658"⟩, ⟨139, "DU/2006/1658"⟩, ⟨160, "DU/2006/1658"⟩, ⟨178, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨50, "DU/2004/1800"⟩, ⟨81, "DU/2004/1800"⟩, ⟨120, "DU/2006/1402"⟩, ⟨132, "DU/2009/712"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_423

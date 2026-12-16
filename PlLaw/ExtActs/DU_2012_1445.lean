import PlLaw.Ext

/-! DU/2012/1445: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1445
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/556" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1964/296"⟩, ⟨6, "DU/2002/1204"⟩, ⟨32, "DU/2010/675"⟩, ⟨214, "DU/2007/331"⟩, ⟨335, "DU/2007/556"⟩, ⟨350, "DU/2010/675"⟩, ⟨362, "DU/1964/296"⟩, ⟨364, "DU/1985/60"⟩, ⟨365, "DU/2002/1068"⟩, ⟨366, "DU/2002/1204"⟩, ⟨369, "DU/2003/717"⟩, ⟨377, "DU/2007/556"⟩, ⟨378, "DU/2010/675"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/1800"⟩, ⟨6, "DU/2004/1807"⟩, ⟨363, "DU/1967/220"⟩, ⟨365, "DU/2004/1800"⟩, ⟨372, "DU/2003/1188"⟩, ⟨376, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1445

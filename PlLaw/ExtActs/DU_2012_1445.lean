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
  | "DU/2007/115" => .uchylony
  | "DU/2007/556" => .obowiazujacy
  | "DU/2008/1159" => .uchylony
  | "DU/2010/1447" => .uchylony
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2012/1101" => .obowiazujacy
  | "DU/2012/1256" => .obowiazujacy
  | "DU/2012/1407" => .obowiazujacy
  | "DU/2012/461" => .uchylony
  | "DU/2012/647" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨324, "DU/1964/296"⟩, ⟨325, "DU/2012/1101"⟩, ⟨325, "DU/2012/1407"⟩, ⟨326, "DU/1985/60"⟩, ⟨327, "DU/2002/1068"⟩, ⟨328, "DU/2002/1204"⟩, ⟨331, "DU/2012/951"⟩, ⟨331, "DU/2003/717"⟩, ⟨339, "DU/2007/556"⟩, ⟨340, "DU/2010/675"⟩, ⟨340, "DU/2012/951"⟩, ⟨340, "DU/2012/1256"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/1800"⟩, ⟨325, "DU/2012/461"⟩, ⟨325, "DU/1967/220"⟩, ⟨326, "DU/2007/115"⟩, ⟨331, "DU/2012/647"⟩, ⟨334, "DU/2008/1159"⟩, ⟨334, "DU/2003/1188"⟩, ⟨338, "DU/2010/1447"⟩, ⟨338, "DU/2004/1807"⟩, ⟨339, "DU/2010/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1445

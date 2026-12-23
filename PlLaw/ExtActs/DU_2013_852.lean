import PlLaw.Ext

/-! DU/2013/852: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_852
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/320" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1990/461" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/760" => .uchylony
  | "DU/2006/709" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2009/599" => .uchylony
  | "DU/2009/67" => .uchylony
  | "DU/2010/593" => .uchylony
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2012/461" => .uchylony
  | "DU/2013/189" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/56"⟩, ⟨10, "DU/1961/320"⟩, ⟨19, "DU/1990/461"⟩, ⟨23, "DU/1999/1063"⟩, ⟨36, "DU/2006/709"⟩, ⟨39, "DU/2008/1055"⟩, ⟨40, "DU/2011/1368"⟩, ⟨40, "DU/2012/1068"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/189"⟩, ⟨10, "DU/2009/599"⟩, ⟨11, "DU/2012/461"⟩, ⟨11, "DU/1967/220"⟩, ⟨19, "DU/2009/67"⟩, ⟨28, "DU/2003/760"⟩, ⟨29, "DU/2010/593"⟩, ⟨29, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_852

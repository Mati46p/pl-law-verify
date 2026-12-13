import PlLaw.Ext

/-! DU/2009/595: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_595
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/85" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2006/1027" => .uchylony
  | "DU/2006/1585" => .uchylony
  | "DU/2006/993" => .uchylony
  | "DU/2008/192" => .uchylony
  | "DU/2008/291" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2009/569" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1189"⟩, ⟨14, "DU/1991/24"⟩, ⟨15, "DU/1991/444"⟩, ⟨16, "DU/1996/703"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/1585"⟩, ⟨13, "DU/2006/993"⟩, ⟨13, "DU/1974/85"⟩, ⟨14, "DU/2008/291"⟩, ⟨15, "DU/2005/435"⟩, ⟨16, "DU/2009/569"⟩, ⟨17, "DU/2008/415"⟩, ⟨17, "DU/2004/1001"⟩, ⟨18, "DU/2006/1027"⟩, ⟨18, "DU/2008/192"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_595

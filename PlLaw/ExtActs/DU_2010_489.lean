import PlLaw.Ext

/-! DU/2010/489: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_489
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1947" => .uchylony
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/2027" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2009/1220" => .uchylony
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1664" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/2003/1568"⟩, ⟨35, "DU/2005/565"⟩, ⟨109, "DU/2005/565"⟩, ⟨169, "DU/1989/163"⟩, ⟨202, "DU/1995/439"⟩, ⟨205, "DU/2001/627"⟩, ⟨206, "DU/2009/1241"⟩, ⟨206, "DU/2009/1664"⟩, ⟨206, "DU/2004/880"⟩, ⟨212, "DU/2005/202"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨169, "DU/2005/2027"⟩, ⟨201, "DU/2005/1947"⟩, ⟨201, "DU/1994/96"⟩, ⟨205, "DU/2008/150"⟩, ⟨206, "DU/2009/1220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_489

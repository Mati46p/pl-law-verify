import PlLaw.Ext

/-! DU/2007/590: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_590
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1953/93" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/2002/1229" => .uchylony
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/360" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨250, "DU/2006/1410"⟩, ⟨346, "DU/1953/93"⟩, ⟨347, "DU/1984/24"⟩, ⟨348, "DU/1991/351"⟩, ⟨349, "DU/2002/558"⟩, ⟨349, "DU/2002/676"⟩, ⟨349, "DU/2006/360"⟩, ⟨349, "DU/2006/1410"⟩, ⟨350, "DU/2006/1410"⟩, ⟨353, "DU/2002/558"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨138, "DU/2004/2416"⟩, ⟨138, "DU/1967/220"⟩, ⟨345, "DU/2005/2104"⟩, ⟨345, "DU/2003/1966"⟩, ⟨348, "DU/2002/1229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_590

import PlLaw.Ext

/-! DU/2014/1699: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1699
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2007/1573" => .uchylony
  | "DU/2007/404" => .uchylony
  | "DU/2010/1704" => .obowiazujacy
  | "DU/2010/1709" => .uchylony
  | "DU/2010/312" => .obowiazujacy
  | "DU/2013/1430" => .uchylony
  | "DU/2014/878" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨96, "DU/2010/312"⟩, ⟨96, "DU/2010/1704"⟩, ⟨103, "DU/2004/1291"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨66, "DU/2014/878"⟩, ⟨78, "DU/2007/1573"⟩, ⟨103, "DU/2007/404"⟩, ⟨106, "DU/2010/1709"⟩, ⟨106, "DU/2013/1430"⟩, ⟨109, "DU/2010/1709"⟩, ⟨109, "DU/2013/1430"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1699

import PlLaw.Ext

/-! DU/2014/82: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_82
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1637" => .uchylony
  | "DU/2011/1768" => .uchylony
  | "DU/2011/970" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/1546" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2009/1240"⟩, ⟨12, "DU/2009/1240"⟩, ⟨110, "DU/2004/1206"⟩, ⟨111, "DU/2004/1206"⟩, ⟨158, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨191, "DU/2010/1637"⟩, ⟨191, "DU/2011/970"⟩, ⟨191, "DU/2011/1768"⟩, ⟨191, "DU/2012/1546"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_82

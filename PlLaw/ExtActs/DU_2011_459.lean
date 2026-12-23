import PlLaw.Ext

/-! DU/2011/459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/24" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/550" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2010/1447" => .uchylony
  | "DU/2010/1593" => .obowiazujacy
  | "DU/2011/226" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/34"⟩, ⟨64, "DU/1984/24"⟩, ⟨65, "DU/2002/1204"⟩, ⟨66, "DU/2010/1593"⟩, ⟨73, "DU/2005/141"⟩, ⟨73, "DU/2005/550"⟩, ⟨73, "DU/2009/206"⟩, ⟨73, "DU/2009/1241"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/226"⟩, ⟨66, "DU/2010/1447"⟩, ⟨66, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_459

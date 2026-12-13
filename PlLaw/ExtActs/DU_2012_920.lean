import PlLaw.Ext

/-! DU/2012/920: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_920
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/18" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2004/258" => .uchylony
  | "DU/2006/1553" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/688" => .uchylony
  | "DU/2010/847" => .uchylony
  | "DU/2011/891" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨49, "DU/2001/1371"⟩, ⟨63, "DU/2008/1505"⟩, ⟨129, "DU/1980/18"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨86, "DU/2009/688"⟩, ⟨86, "DU/2010/847"⟩, ⟨86, "DU/2011/891"⟩, ⟨87, "DU/2004/258"⟩, ⟨87, "DU/2006/1553"⟩, ⟨88, "DU/2009/688"⟩, ⟨88, "DU/2010/847"⟩, ⟨88, "DU/2011/891"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_920

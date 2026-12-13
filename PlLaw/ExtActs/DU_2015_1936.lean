import PlLaw.Ext

/-! DU/2015/1936: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1936
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1235" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1515" => .uchylony
  | "DU/2015/1651" => .uchylony
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1227"⟩, ⟨145, "DU/2001/627"⟩, ⟨148, "DU/2015/1688"⟩, ⟨148, "DU/2004/880"⟩, ⟨164, "DU/2011/789"⟩, ⟨165, "DU/2013/21"⟩, ⟨178, "DU/2011/789"⟩, ⟨179, "DU/1990/95"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1235"⟩, ⟨145, "DU/2013/1232"⟩, ⟨148, "DU/2015/1651"⟩, ⟨179, "DU/2015/1515"⟩, ⟨179, "DU/2015/1890"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1936

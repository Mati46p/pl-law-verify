import PlLaw.Ext

/-! DU/2015/1320: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1320
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/320" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2013/1014" => .obowiazujacy
  | "DU/2013/758" => .uchylony
  | "DU/2013/852" => .obowiazujacy
  | "DU/2014/1554" => .obowiazujacy
  | "DU/2015/611" => .uchylony
  | "DU/2015/735" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1368"⟩, ⟨112, "DU/1961/320"⟩, ⟨113, "DU/2013/1014"⟩, ⟨113, "DU/2014/1554"⟩, ⟨113, "DU/2001/1545"⟩, ⟨120, "DU/2008/1055"⟩, ⟨120, "DU/2013/852"⟩, ⟨129, "DU/2012/1068"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/611"⟩, ⟨112, "DU/2015/735"⟩, ⟨113, "DU/2013/758"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1320

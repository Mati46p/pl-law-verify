import PlLaw.Ext

/-! DU/2013/747: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_747
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/163" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2010/512" => .uchylony
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/764" => .obowiazujacy
  | "DU/2012/1456" => .obowiazujacy
  | "DU/2012/592" => .uchylony
  | "DU/2012/908" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/235"⟩, ⟨0, "DU/2011/764"⟩, ⟨0, "DU/2011/1016"⟩, ⟨41, "DU/2012/908"⟩, ⟨41, "DU/2012/1456"⟩, ⟨41, "DU/1994/163"⟩, ⟨42, "DU/1999/636"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨41, "DU/2012/592"⟩, ⟨42, "DU/2010/512"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_747

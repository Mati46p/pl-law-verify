import PlLaw.Ext

/-! DU/2013/1012: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1012
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/1317" => .uchylony
  | "DU/2009/308" => .obowiazujacy
  | "DU/2009/711" => .uchylony
  | "DU/2010/226" => .obowiazujacy
  | "DU/2011/196" => .obowiazujacy
  | "DU/2011/397" => .uchylony
  | "DU/2012/1149" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/1992/86"⟩, ⟨22, "DU/2006/1119"⟩, ⟨29, "DU/2009/308"⟩, ⟨30, "DU/2010/226"⟩, ⟨30, "DU/2011/196"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/711"⟩, ⟨0, "DU/1995/18"⟩, ⟨21, "DU/2011/397"⟩, ⟨22, "DU/2012/1149"⟩, ⟨23, "DU/2008/1317"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1012

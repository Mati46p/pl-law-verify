import PlLaw.Ext

/-! DU/2013/798: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_798
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/243" => .obowiazujacy
  | "DU/2007/674" => .obowiazujacy
  | "DU/2010/1537" => .obowiazujacy
  | "DU/2011/804" => .uchylony
  | "DU/2012/1244" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/2007/674"⟩, ⟨30, "DU/2007/675"⟩, ⟨30, "DU/2009/1318"⟩, ⟨30, "DU/2011/805"⟩, ⟨31, "DU/2011/641"⟩, ⟨32, "DU/2010/1537"⟩, ⟨32, "DU/2010/1538"⟩, ⟨33, "DU/1995/243"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨30, "DU/2011/804"⟩, ⟨33, "DU/2012/1244"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_798

import PlLaw.Ext

/-! DU/2016/344: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_344
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2013/1312" => .obowiazujacy
  | "DU/2013/361" => .obowiazujacy
  | "DU/2014/1487" => .obowiazujacy
  | "DU/2014/324" => .obowiazujacy
  | "DU/2015/350" => .obowiazujacy
  | "DU/2015/908" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/361"⟩, ⟨0, "DU/2013/1312"⟩, ⟨0, "DU/2014/324"⟩, ⟨0, "DU/2014/1487"⟩, ⟨0, "DU/2015/350"⟩, ⟨0, "DU/2015/908"⟩, ⟨61, "DU/2014/324"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_344

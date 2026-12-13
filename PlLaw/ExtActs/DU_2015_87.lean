import PlLaw.Ext

/-! DU/2015/87: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_87
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/2013/1399" => .uchylony
  | "DU/2013/1593" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/594" => .uchylony
  | "DU/2014/1619" => .uchylony
  | "DU/2015/87" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1593"⟩, ⟨0, "DU/1996/622"⟩, ⟨89, "DU/1966/151"⟩, ⟨94, "DU/2013/21"⟩, ⟨106, "DU/2015/87"⟩, ⟨106, "DU/1966/151"⟩, ⟨109, "DU/1966/151"⟩, ⟨112, "DU/1990/95"⟩, ⟨116, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1399"⟩, ⟨89, "DU/2014/1619"⟩, ⟨106, "DU/2014/1619"⟩, ⟨112, "DU/2013/594"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_87

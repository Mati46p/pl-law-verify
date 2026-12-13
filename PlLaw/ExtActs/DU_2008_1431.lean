import PlLaw.Ext

/-! DU/2008/1431: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1431
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1986/180" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2004/1688" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/1367" => .obowiazujacy
  | "DU/2008/728" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨47, "DU/1964/93"⟩, ⟨48, "DU/1964/296"⟩, ⟨85, "DU/1991/350"⟩, ⟨86, "DU/2008/1056"⟩, ⟨86, "DU/2008/1367"⟩, ⟨86, "DU/2004/593"⟩, ⟨95, "DU/1964/59"⟩, ⟨96, "DU/1997/553"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨78, "DU/2004/1688"⟩, ⟨78, "DU/1986/180"⟩, ⟨85, "DU/2000/176"⟩, ⟨86, "DU/2008/728"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1431

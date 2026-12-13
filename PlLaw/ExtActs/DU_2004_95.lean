import PlLaw.Ext

/-! DU/2004/95: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_95
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/297" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2002/1567" => .uchylony
  | "DU/2002/2052" => .uchylony
  | "DU/2003/450" => .obowiazujacy
  | "DU/2003/532" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨154, "DU/2003/532"⟩, ⟨154, "DU/2003/2018"⟩, ⟨154, "DU/1991/27"⟩, ⟨171, "DU/1960/168"⟩, ⟨212, "DU/1971/114"⟩, ⟨213, "DU/2003/532"⟩, ⟨213, "DU/2003/2018"⟩, ⟨213, "DU/1991/27"⟩, ⟨217, "DU/1990/198"⟩, ⟨217, "DU/1998/668"⟩, ⟨217, "DU/2003/450"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1999/1178"⟩, ⟨154, "DU/2002/1567"⟩, ⟨154, "DU/2002/2052"⟩, ⟨213, "DU/2002/1567"⟩, ⟨213, "DU/2002/2052"⟩, ⟨217, "DU/1949/297"⟩, ⟨217, "DU/1988/324"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_95

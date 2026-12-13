import PlLaw.Ext

/-! DU/1996/622: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_622
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/6" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/196" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1994/388"⟩, ⟨78, "DU/1996/496"⟩, ⟨83, "DU/1996/261"⟩, ⟨83, "DU/1996/496"⟩, ⟨83, "DU/1990/95"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨78, "DU/1994/196"⟩, ⟨78, "DU/1995/446"⟩, ⟨78, "DU/1980/6"⟩, ⟨83, "DU/1996/74"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_622

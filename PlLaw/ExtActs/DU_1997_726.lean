import PlLaw.Ext

/-! DU/1997/726: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_726
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1996/145" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/414"⟩, ⟨0, "DU/1996/465"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1996/680"⟩, ⟨0, "DU/1997/554"⟩, ⟨101, "DU/1996/496"⟩, ⟨163, "DU/1991/131"⟩, ⟨163, "DU/1995/31"⟩, ⟨164, "DU/1996/496"⟩, ⟨164, "DU/1997/554"⟩, ⟨178, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨101, "DU/1994/415"⟩, ⟨163, "DU/1994/96"⟩, ⟨163, "DU/1996/145"⟩, ⟨164, "DU/1994/96"⟩, ⟨177, "DU/1994/415"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_726

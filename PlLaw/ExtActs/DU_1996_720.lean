import PlLaw.Ext

/-! DU/1996/720: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_720
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/103" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1990/503" => .uchylony
  | "DU/1990/84" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/458" => .uchylony
  | "DU/1992/341" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1994/160" => .uchylony
  | "DU/1994/615" => .uchylony
  | "DU/1994/703" => .uchylony
  | "DU/1995/641" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/85"⟩, ⟨0, "DU/1996/496"⟩, ⟨45, "DU/1985/100"⟩, ⟨45, "DU/1992/85"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/442"⟩, ⟨45, "DU/1984/103"⟩, ⟨45, "DU/1990/84"⟩, ⟨45, "DU/1990/503"⟩, ⟨45, "DU/1991/442"⟩, ⟨45, "DU/1991/458"⟩, ⟨45, "DU/1992/341"⟩, ⟨45, "DU/1994/160"⟩, ⟨45, "DU/1994/615"⟩, ⟨45, "DU/1994/703"⟩, ⟨45, "DU/1995/641"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_720

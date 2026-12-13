import PlLaw.Ext

/-! DU/1996/621: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_621
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/103" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1990/503" => .uchylony
  | "DU/1990/84" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/458" => .uchylony
  | "DU/1992/341" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/344" => .uchylony
  | "DU/1994/160" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/472" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/615" => .uchylony
  | "DU/1994/685" => .uchylony
  | "DU/1994/703" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/641" => .uchylony
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/127"⟩, ⟨0, "DU/1996/496"⟩, ⟨47, "DU/1985/100"⟩, ⟨47, "DU/1992/85"⟩, ⟨48, "DU/1994/591"⟩, ⟨48, "DU/1995/601"⟩, ⟨48, "DU/1995/640"⟩, ⟨48, "DU/1996/496"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1992/341"⟩, ⟨0, "DU/1994/472"⟩, ⟨47, "DU/1984/103"⟩, ⟨47, "DU/1990/84"⟩, ⟨47, "DU/1990/503"⟩, ⟨47, "DU/1991/442"⟩, ⟨47, "DU/1991/458"⟩, ⟨47, "DU/1992/341"⟩, ⟨47, "DU/1994/160"⟩, ⟨47, "DU/1994/615"⟩, ⟨47, "DU/1994/703"⟩, ⟨47, "DU/1995/641"⟩, ⟨48, "DU/1993/344"⟩, ⟨48, "DU/1994/344"⟩, ⟨48, "DU/1994/685"⟩, ⟨48, "DU/1995/390"⟩, ⟨48, "DU/1996/402"⟩, ⟨48, "DU/1991/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_621

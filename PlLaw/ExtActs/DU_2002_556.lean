import PlLaw.Ext

/-! DU/2002/556: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_556
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1991/372" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/491" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2002/89" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨46, "DU/1974/141"⟩, ⟨49, "DU/2001/1793"⟩, ⟨167, "DU/1964/296"⟩, ⟨188, "DU/1992/84"⟩, ⟨188, "DU/1996/110"⟩, ⟨188, "DU/2000/136"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨49, "DU/2001/1080"⟩, ⟨49, "DU/2002/89"⟩, ⟨188, "DU/1990/19"⟩, ⟨188, "DU/1990/59"⟩, ⟨188, "DU/1990/298"⟩, ⟨188, "DU/1991/372"⟩, ⟨188, "DU/1991/457"⟩, ⟨188, "DU/1991/491"⟩, ⟨188, "DU/1994/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_556

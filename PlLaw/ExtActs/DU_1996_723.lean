import PlLaw.Ext

/-! DU/1996/723: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_723
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/400"⟩, ⟨0, "DU/1992/86"⟩, ⟨0, "DU/1992/254"⟩, ⟨0, "DU/1994/214"⟩, ⟨0, "DU/1996/496"⟩, ⟨95, "DU/1991/234"⟩, ⟨95, "DU/1994/163"⟩, ⟨95, "DU/1996/110"⟩, ⟨95, "DU/1996/355"⟩, ⟨100, "DU/1991/400"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1995/17"⟩, ⟨0, "DU/1995/163"⟩, ⟨95, "DU/1996/2"⟩, ⟨95, "DU/1996/283"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_723

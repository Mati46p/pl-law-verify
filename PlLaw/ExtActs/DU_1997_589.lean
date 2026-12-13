import PlLaw.Ext

/-! DU/1997/589: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_589
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/234" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1996/315" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/518" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/59"⟩, ⟨0, "DU/1996/315"⟩, ⟨0, "DU/1997/484"⟩, ⟨1, "DU/1991/234"⟩, ⟨1, "DU/1994/163"⟩, ⟨1, "DU/1996/110"⟩, ⟨1, "DU/1996/355"⟩, ⟨1, "DU/1996/723"⟩, ⟨1, "DU/1997/518"⟩, ⟨1, "DU/1997/554"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/402"⟩, ⟨0, "DU/1997/153"⟩, ⟨1, "DU/1996/2"⟩, ⟨1, "DU/1996/283"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_589

import PlLaw.Ext

/-! DU/1996/686: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_686
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/335" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/561"⟩, ⟨0, "DU/1994/163"⟩, ⟨15, "DU/1991/234"⟩, ⟨34, "DU/1993/646"⟩, ⟨34, "DU/1994/163"⟩, ⟨34, "DU/1994/419"⟩, ⟨34, "DU/1994/547"⟩, ⟨34, "DU/1994/626"⟩, ⟨34, "DU/1995/25"⟩, ⟨34, "DU/1995/654"⟩, ⟨34, "DU/1996/395"⟩, ⟨34, "DU/1991/350"⟩, ⟨37, "DU/1993/646"⟩, ⟨37, "DU/1994/163"⟩, ⟨37, "DU/1994/406"⟩, ⟨37, "DU/1994/419"⟩, ⟨37, "DU/1994/547"⟩, ⟨37, "DU/1994/627"⟩, ⟨37, "DU/1995/25"⟩, ⟨37, "DU/1995/433"⟩, ⟨37, "DU/1995/478"⟩, ⟨37, "DU/1995/654"⟩, ⟨37, "DU/1995/704"⟩, ⟨37, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/335"⟩, ⟨34, "DU/1993/416"⟩, ⟨34, "DU/1994/602"⟩, ⟨34, "DU/1996/113"⟩, ⟨37, "DU/1993/482"⟩, ⟨37, "DU/1994/2"⟩, ⟨37, "DU/1994/368"⟩, ⟨37, "DU/1994/602"⟩, ⟨37, "DU/1996/113"⟩, ⟨37, "DU/1996/146"⟩, ⟨37, "DU/1996/405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_686

import PlLaw.Ext

/-! DU/1996/776: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_776
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/132" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/1993/646"⟩, ⟨19, "DU/1994/163"⟩, ⟨19, "DU/1994/419"⟩, ⟨19, "DU/1994/547"⟩, ⟨19, "DU/1994/626"⟩, ⟨19, "DU/1995/25"⟩, ⟨19, "DU/1995/654"⟩, ⟨19, "DU/1996/395"⟩, ⟨19, "DU/1996/638"⟩, ⟨19, "DU/1996/686"⟩, ⟨19, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/1993/416"⟩, ⟨19, "DU/1994/602"⟩, ⟨19, "DU/1996/113"⟩, ⟨20, "DU/1994/132"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_776

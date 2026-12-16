import PlLaw.Ext

/-! DU/1998/430: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_430
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/646" => .obowiazujacy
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
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/538" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/646"⟩, ⟨0, "DU/1994/163"⟩, ⟨0, "DU/1994/419"⟩, ⟨0, "DU/1994/547"⟩, ⟨0, "DU/1994/626"⟩, ⟨0, "DU/1995/25"⟩, ⟨0, "DU/1995/654"⟩, ⟨0, "DU/1996/395"⟩, ⟨0, "DU/1996/638"⟩, ⟨0, "DU/1996/686"⟩, ⟨0, "DU/1996/776"⟩, ⟨0, "DU/1997/164"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1997/776"⟩, ⟨0, "DU/1997/926"⟩, ⟨0, "DU/1997/934"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1993/416"⟩, ⟨0, "DU/1994/602"⟩, ⟨0, "DU/1996/113"⟩, ⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/449"⟩, ⟨0, "DU/1997/538"⟩, ⟨0, "DU/1997/592"⟩, ⟨0, "DU/1997/932"⟩, ⟨0, "DU/1997/933"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_430

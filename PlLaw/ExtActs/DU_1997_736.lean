import PlLaw.Ext

/-! DU/1997/736: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_736
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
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
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/106" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/492" => .uchylony
  | "DU/1997/510" => .uchylony
  | "DU/1997/538" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/685" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1993/646"⟩, ⟨1, "DU/1994/163"⟩, ⟨1, "DU/1994/406"⟩, ⟨1, "DU/1994/419"⟩, ⟨1, "DU/1994/547"⟩, ⟨1, "DU/1994/627"⟩, ⟨1, "DU/1995/25"⟩, ⟨1, "DU/1995/433"⟩, ⟨1, "DU/1995/478"⟩, ⟨1, "DU/1995/654"⟩, ⟨1, "DU/1995/704"⟩, ⟨1, "DU/1996/639"⟩, ⟨1, "DU/1996/686"⟩, ⟨1, "DU/1997/44"⟩, ⟨1, "DU/1997/484"⟩, ⟨1, "DU/1992/86"⟩, ⟨2, "DU/1993/646"⟩, ⟨2, "DU/1994/163"⟩, ⟨2, "DU/1994/419"⟩, ⟨2, "DU/1994/547"⟩, ⟨2, "DU/1994/626"⟩, ⟨2, "DU/1995/25"⟩, ⟨2, "DU/1995/654"⟩, ⟨2, "DU/1996/395"⟩, ⟨2, "DU/1996/638"⟩, ⟨2, "DU/1996/686"⟩, ⟨2, "DU/1996/776"⟩, ⟨2, "DU/1997/164"⟩, ⟨2, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/106"⟩, ⟨0, "DU/1997/510"⟩, ⟨1, "DU/1993/482"⟩, ⟨1, "DU/1994/2"⟩, ⟨1, "DU/1994/368"⟩, ⟨1, "DU/1994/602"⟩, ⟨1, "DU/1996/113"⟩, ⟨1, "DU/1996/146"⟩, ⟨1, "DU/1996/405"⟩, ⟨1, "DU/1997/153"⟩, ⟨1, "DU/1997/592"⟩, ⟨1, "DU/1997/685"⟩, ⟨2, "DU/1993/416"⟩, ⟨2, "DU/1994/602"⟩, ⟨2, "DU/1996/113"⟩, ⟨2, "DU/1997/153"⟩, ⟨2, "DU/1997/449"⟩, ⟨2, "DU/1997/538"⟩, ⟨2, "DU/1997/592"⟩, ⟨30, "DU/1997/492"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_736

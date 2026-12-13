import PlLaw.Ext

/-! DU/1999/689: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_689
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/74" => .uchylony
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
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1121" => .uchylony
  | "DU/1998/685" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/484" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1997/943"⟩, ⟨17, "DU/1998/1122"⟩, ⟨17, "DU/1999/412"⟩, ⟨128, "DU/1997/943"⟩, ⟨131, "DU/1993/646"⟩, ⟨131, "DU/1994/163"⟩, ⟨131, "DU/1994/419"⟩, ⟨131, "DU/1994/547"⟩, ⟨131, "DU/1994/626"⟩, ⟨131, "DU/1995/25"⟩, ⟨131, "DU/1995/654"⟩, ⟨131, "DU/1996/395"⟩, ⟨131, "DU/1996/638"⟩, ⟨131, "DU/1996/686"⟩, ⟨131, "DU/1996/776"⟩, ⟨131, "DU/1997/164"⟩, ⟨131, "DU/1997/770"⟩, ⟨131, "DU/1997/776"⟩, ⟨131, "DU/1997/926"⟩, ⟨131, "DU/1997/943"⟩, ⟨131, "DU/1998/430"⟩, ⟨131, "DU/1998/471"⟩, ⟨131, "DU/1998/756"⟩, ⟨131, "DU/1998/887"⟩, ⟨131, "DU/1998/930"⟩, ⟨131, "DU/1991/350"⟩, ⟨134, "DU/1993/646"⟩, ⟨134, "DU/1994/163"⟩, ⟨134, "DU/1994/406"⟩, ⟨134, "DU/1994/419"⟩, ⟨134, "DU/1994/547"⟩, ⟨134, "DU/1994/627"⟩, ⟨134, "DU/1995/25"⟩, ⟨134, "DU/1995/433"⟩, ⟨134, "DU/1995/478"⟩, ⟨134, "DU/1995/654"⟩, ⟨134, "DU/1995/704"⟩, ⟨134, "DU/1996/639"⟩, ⟨134, "DU/1996/686"⟩, ⟨134, "DU/1997/44"⟩, ⟨134, "DU/1997/484"⟩, ⟨134, "DU/1997/770"⟩, ⟨134, "DU/1997/776"⟩, ⟨134, "DU/1997/926"⟩, ⟨134, "DU/1997/939"⟩, ⟨134, "DU/1998/383"⟩, ⟨134, "DU/1998/756"⟩, ⟨134, "DU/1998/887"⟩, ⟨134, "DU/1998/931"⟩, ⟨134, "DU/1999/484"⟩, ⟨134, "DU/1992/86"⟩, ⟨142, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨128, "DU/1991/74"⟩, ⟨131, "DU/1993/416"⟩, ⟨131, "DU/1994/602"⟩, ⟨131, "DU/1996/113"⟩, ⟨131, "DU/1997/153"⟩, ⟨131, "DU/1997/449"⟩, ⟨131, "DU/1997/538"⟩, ⟨131, "DU/1997/592"⟩, ⟨131, "DU/1997/932"⟩, ⟨131, "DU/1997/933"⟩, ⟨131, "DU/1998/685"⟩, ⟨131, "DU/1998/1121"⟩, ⟨134, "DU/1993/482"⟩, ⟨134, "DU/1994/2"⟩, ⟨134, "DU/1994/368"⟩, ⟨134, "DU/1994/602"⟩, ⟨134, "DU/1996/113"⟩, ⟨134, "DU/1996/146"⟩, ⟨134, "DU/1996/405"⟩, ⟨134, "DU/1997/153"⟩, ⟨134, "DU/1997/592"⟩, ⟨134, "DU/1997/685"⟩, ⟨134, "DU/1997/754"⟩, ⟨134, "DU/1997/932"⟩, ⟨134, "DU/1997/933"⟩, ⟨134, "DU/1997/945"⟩, ⟨134, "DU/1998/685"⟩, ⟨134, "DU/1998/1112"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_689

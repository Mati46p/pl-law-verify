import PlLaw.Ext

/-! DU/2000/488: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_488
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/398" => .uchylony
  | "DU/1990/465" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/205" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/472" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/487" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/1998/602" => .uchylony
  | "DU/1998/685" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/428" => .uchylony
  | "DU/1999/484" => .obowiazujacy
  | "DU/1999/618" => .obowiazujacy
  | "DU/1999/681" => .uchylony
  | "DU/1999/689" => .obowiazujacy
  | "DU/1999/701" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/770"⟩, ⟨0, "DU/1999/618"⟩, ⟨148, "DU/1993/646"⟩, ⟨148, "DU/1994/163"⟩, ⟨148, "DU/1994/406"⟩, ⟨148, "DU/1994/419"⟩, ⟨148, "DU/1994/547"⟩, ⟨148, "DU/1994/627"⟩, ⟨148, "DU/1995/25"⟩, ⟨148, "DU/1995/433"⟩, ⟨148, "DU/1995/478"⟩, ⟨148, "DU/1995/654"⟩, ⟨148, "DU/1995/704"⟩, ⟨148, "DU/1996/639"⟩, ⟨148, "DU/1996/686"⟩, ⟨148, "DU/1997/44"⟩, ⟨148, "DU/1997/484"⟩, ⟨148, "DU/1997/770"⟩, ⟨148, "DU/1997/776"⟩, ⟨148, "DU/1997/926"⟩, ⟨148, "DU/1997/939"⟩, ⟨148, "DU/1998/383"⟩, ⟨148, "DU/1998/756"⟩, ⟨148, "DU/1998/887"⟩, ⟨148, "DU/1998/931"⟩, ⟨148, "DU/1999/484"⟩, ⟨148, "DU/1999/689"⟩, ⟨148, "DU/1999/1101"⟩, ⟨148, "DU/1992/86"⟩, ⟨159, "DU/1999/618"⟩, ⟨160, "DU/1998/1060"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/398"⟩, ⟨0, "DU/1990/465"⟩, ⟨0, "DU/1993/205"⟩, ⟨0, "DU/1995/472"⟩, ⟨0, "DU/1997/443"⟩, ⟨0, "DU/1999/681"⟩, ⟨148, "DU/1993/482"⟩, ⟨148, "DU/1994/2"⟩, ⟨148, "DU/1994/368"⟩, ⟨148, "DU/1994/602"⟩, ⟨148, "DU/1996/113"⟩, ⟨148, "DU/1996/146"⟩, ⟨148, "DU/1996/405"⟩, ⟨148, "DU/1997/153"⟩, ⟨148, "DU/1997/592"⟩, ⟨148, "DU/1997/685"⟩, ⟨148, "DU/1997/754"⟩, ⟨148, "DU/1997/932"⟩, ⟨148, "DU/1997/933"⟩, ⟨148, "DU/1997/945"⟩, ⟨148, "DU/1998/685"⟩, ⟨148, "DU/1998/1112"⟩, ⟨149, "DU/1995/487"⟩, ⟨159, "DU/1999/428"⟩, ⟨159, "DU/1999/681"⟩, ⟨159, "DU/1999/701"⟩, ⟨159, "DU/1997/443"⟩, ⟨160, "DU/1998/602"⟩, ⟨161, "DU/1990/398"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_488

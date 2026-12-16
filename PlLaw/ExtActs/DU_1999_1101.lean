import PlLaw.Ext

/-! DU/1999/1101: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_1101
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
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
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/44" => .obowiazujacy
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
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/484" => .obowiazujacy
  | "DU/1999/689" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/646"⟩, ⟨0, "DU/1994/163"⟩, ⟨0, "DU/1994/406"⟩, ⟨0, "DU/1994/419"⟩, ⟨0, "DU/1994/547"⟩, ⟨0, "DU/1994/627"⟩, ⟨0, "DU/1995/25"⟩, ⟨0, "DU/1995/433"⟩, ⟨0, "DU/1995/478"⟩, ⟨0, "DU/1995/654"⟩, ⟨0, "DU/1995/704"⟩, ⟨0, "DU/1996/639"⟩, ⟨0, "DU/1996/686"⟩, ⟨0, "DU/1997/44"⟩, ⟨0, "DU/1997/484"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1997/776"⟩, ⟨0, "DU/1997/926"⟩, ⟨0, "DU/1997/939"⟩, ⟨0, "DU/1998/383"⟩, ⟨0, "DU/1998/756"⟩, ⟨0, "DU/1998/887"⟩, ⟨0, "DU/1998/931"⟩, ⟨0, "DU/1999/484"⟩, ⟨0, "DU/1999/689"⟩, ⟨0, "DU/1992/86"⟩, ⟨26, "DU/1997/776"⟩, ⟨26, "DU/1997/1082"⟩, ⟨26, "DU/1998/628"⟩, ⟨26, "DU/1998/668"⟩, ⟨26, "DU/1998/887"⟩, ⟨26, "DU/1998/1019"⟩, ⟨26, "DU/1998/1118"⟩, ⟨26, "DU/1999/486"⟩, ⟨26, "DU/1999/1001"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1993/482"⟩, ⟨0, "DU/1994/2"⟩, ⟨0, "DU/1994/368"⟩, ⟨0, "DU/1994/602"⟩, ⟨0, "DU/1996/113"⟩, ⟨0, "DU/1996/146"⟩, ⟨0, "DU/1996/405"⟩, ⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/592"⟩, ⟨0, "DU/1997/685"⟩, ⟨0, "DU/1997/754"⟩, ⟨0, "DU/1997/932"⟩, ⟨0, "DU/1997/933"⟩, ⟨0, "DU/1997/945"⟩, ⟨0, "DU/1998/685"⟩, ⟨0, "DU/1998/1112"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_1101

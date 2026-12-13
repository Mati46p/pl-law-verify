import PlLaw.Ext

/-! DU/1997/44: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_44
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/99" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/127" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/321" => .uchylony
  | "DU/1991/446" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/629" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/118" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/384" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/601" => .uchylony
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/700" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/177" => .uchylony
  | "DU/1996/199" => .uchylony
  | "DU/1996/33" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1994/591"⟩, ⟨12, "DU/1996/496"⟩, ⟨108, "DU/1991/464"⟩, ⟨108, "DU/1993/212"⟩, ⟨108, "DU/1994/388"⟩, ⟨108, "DU/1995/486"⟩, ⟨108, "DU/1996/496"⟩, ⟨108, "DU/1996/775"⟩, ⟨109, "DU/1990/198"⟩, ⟨109, "DU/1991/179"⟩, ⟨109, "DU/1993/127"⟩, ⟨109, "DU/1993/212"⟩, ⟨109, "DU/1993/646"⟩, ⟨109, "DU/1994/627"⟩, ⟨109, "DU/1995/310"⟩, ⟨109, "DU/1995/426"⟩, ⟨109, "DU/1995/700"⟩, ⟨109, "DU/1995/713"⟩, ⟨110, "DU/1993/646"⟩, ⟨110, "DU/1994/163"⟩, ⟨110, "DU/1994/406"⟩, ⟨110, "DU/1994/419"⟩, ⟨110, "DU/1994/547"⟩, ⟨110, "DU/1994/627"⟩, ⟨110, "DU/1995/25"⟩, ⟨110, "DU/1995/433"⟩, ⟨110, "DU/1995/478"⟩, ⟨110, "DU/1995/654"⟩, ⟨110, "DU/1995/704"⟩, ⟨110, "DU/1996/639"⟩, ⟨110, "DU/1996/686"⟩, ⟨110, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/1990/298"⟩, ⟨12, "DU/1991/253"⟩, ⟨12, "DU/1991/480"⟩, ⟨12, "DU/1994/685"⟩, ⟨12, "DU/1996/405"⟩, ⟨108, "DU/1991/127"⟩, ⟨108, "DU/1991/446"⟩, ⟨108, "DU/1993/629"⟩, ⟨108, "DU/1994/96"⟩, ⟨108, "DU/1994/118"⟩, ⟨108, "DU/1994/384"⟩, ⟨108, "DU/1994/415"⟩, ⟨108, "DU/1994/601"⟩, ⟨108, "DU/1996/33"⟩, ⟨108, "DU/1996/405"⟩, ⟨108, "DU/1985/99"⟩, ⟨109, "DU/1988/324"⟩, ⟨109, "DU/1990/149"⟩, ⟨109, "DU/1990/504"⟩, ⟨109, "DU/1991/128"⟩, ⟨109, "DU/1991/321"⟩, ⟨109, "DU/1991/452"⟩, ⟨109, "DU/1991/457"⟩, ⟨109, "DU/1991/460"⟩, ⟨109, "DU/1994/96"⟩, ⟨109, "DU/1995/446"⟩, ⟨109, "DU/1996/177"⟩, ⟨109, "DU/1996/199"⟩, ⟨110, "DU/1993/482"⟩, ⟨110, "DU/1994/2"⟩, ⟨110, "DU/1994/368"⟩, ⟨110, "DU/1994/602"⟩, ⟨110, "DU/1996/113"⟩, ⟨110, "DU/1996/146"⟩, ⟨110, "DU/1996/405"⟩, ⟨111, "DU/1996/199"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_44

import PlLaw.Ext

/-! DU/1997/776: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_776
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1982/267" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/58" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/472" => .uchylony
  | "DU/1992/321" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/344" => .uchylony
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/486" => .uchylony
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/339" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/516" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/670" => .uchylony
  | "DU/1994/685" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/390" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/435" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/577" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/34" => .uchylony
  | "DU/1996/357" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/636" => .uchylony
  | "DU/1996/640" => .uchylony
  | "DU/1996/647" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/687" => .uchylony
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/128" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/692" => .obowiazujacy
  | "DU/1997/722" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1974/141"⟩, ⟨28, "DU/1984/268"⟩, ⟨28, "DU/1989/190"⟩, ⟨28, "DU/1990/206"⟩, ⟨28, "DU/1990/390"⟩, ⟨28, "DU/1991/24"⟩, ⟨28, "DU/1991/350"⟩, ⟨28, "DU/1992/84"⟩, ⟨28, "DU/1996/461"⟩, ⟨28, "DU/1997/569"⟩, ⟨28, "DU/1997/725"⟩, ⟨361, "DU/1994/591"⟩, ⟨361, "DU/1995/601"⟩, ⟨361, "DU/1995/640"⟩, ⟨361, "DU/1996/496"⟩, ⟨361, "DU/1996/621"⟩, ⟨361, "DU/1997/348"⟩, ⟨361, "DU/1997/484"⟩, ⟨361, "DU/1997/770"⟩, ⟨361, "DU/1997/775"⟩, ⟨363, "DU/1994/591"⟩, ⟨363, "DU/1997/183"⟩, ⟨363, "DU/1997/272"⟩, ⟨363, "DU/1997/554"⟩, ⟨413, "DU/1993/646"⟩, ⟨413, "DU/1995/25"⟩, ⟨413, "DU/1995/426"⟩, ⟨471, "DU/1993/646"⟩, ⟨471, "DU/1994/163"⟩, ⟨471, "DU/1994/419"⟩, ⟨471, "DU/1994/547"⟩, ⟨471, "DU/1994/626"⟩, ⟨471, "DU/1995/25"⟩, ⟨471, "DU/1995/654"⟩, ⟨471, "DU/1996/395"⟩, ⟨471, "DU/1996/638"⟩, ⟨471, "DU/1996/686"⟩, ⟨471, "DU/1996/776"⟩, ⟨471, "DU/1997/164"⟩, ⟨471, "DU/1997/770"⟩, ⟨471, "DU/1991/350"⟩, ⟨475, "DU/1993/646"⟩, ⟨475, "DU/1994/163"⟩, ⟨475, "DU/1994/406"⟩, ⟨475, "DU/1994/419"⟩, ⟨475, "DU/1994/547"⟩, ⟨475, "DU/1994/627"⟩, ⟨475, "DU/1995/25"⟩, ⟨475, "DU/1995/433"⟩, ⟨475, "DU/1995/478"⟩, ⟨475, "DU/1995/654"⟩, ⟨475, "DU/1995/704"⟩, ⟨475, "DU/1996/639"⟩, ⟨475, "DU/1996/686"⟩, ⟨475, "DU/1997/44"⟩, ⟨475, "DU/1997/484"⟩, ⟨475, "DU/1997/770"⟩, ⟨475, "DU/1992/86"⟩, ⟨478, "DU/1993/127"⟩, ⟨478, "DU/1995/702"⟩, ⟨480, "DU/1997/255"⟩, ⟨480, "DU/1997/403"⟩, ⟨480, "DU/1997/569"⟩, ⟨480, "DU/1997/692"⟩, ⟨480, "DU/1997/770"⟩, ⟨495, "DU/1960/168"⟩, ⟨495, "DU/1964/93"⟩, ⟨498, "DU/1991/350"⟩, ⟨498, "DU/1992/85"⟩, ⟨498, "DU/1993/127"⟩, ⟨498, "DU/1995/25"⟩, ⟨498, "DU/1996/461"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/1982/267"⟩, ⟨28, "DU/1986/1"⟩, ⟨28, "DU/1990/58"⟩, ⟨28, "DU/1990/506"⟩, ⟨28, "DU/1991/422"⟩, ⟨28, "DU/1992/321"⟩, ⟨28, "DU/1994/339"⟩, ⟨28, "DU/1994/516"⟩, ⟨28, "DU/1995/17"⟩, ⟨28, "DU/1996/636"⟩, ⟨28, "DU/1996/687"⟩, ⟨28, "DU/1997/153"⟩, ⟨361, "DU/1993/344"⟩, ⟨361, "DU/1994/344"⟩, ⟨361, "DU/1994/685"⟩, ⟨361, "DU/1995/390"⟩, ⟨361, "DU/1996/402"⟩, ⟨361, "DU/1996/647"⟩, ⟨361, "DU/1991/18"⟩, ⟨363, "DU/1997/754"⟩, ⟨413, "DU/1993/486"⟩, ⟨413, "DU/1996/357"⟩, ⟨413, "DU/1997/117"⟩, ⟨413, "DU/1980/111"⟩, ⟨471, "DU/1993/416"⟩, ⟨471, "DU/1994/602"⟩, ⟨471, "DU/1996/113"⟩, ⟨471, "DU/1997/153"⟩, ⟨471, "DU/1997/449"⟩, ⟨471, "DU/1997/538"⟩, ⟨471, "DU/1997/592"⟩, ⟨475, "DU/1993/482"⟩, ⟨475, "DU/1994/2"⟩, ⟨475, "DU/1994/368"⟩, ⟨475, "DU/1994/602"⟩, ⟨475, "DU/1996/113"⟩, ⟨475, "DU/1996/146"⟩, ⟨475, "DU/1996/405"⟩, ⟨475, "DU/1997/153"⟩, ⟨475, "DU/1997/592"⟩, ⟨475, "DU/1997/685"⟩, ⟨475, "DU/1997/754"⟩, ⟨478, "DU/1993/50"⟩, ⟨478, "DU/1993/599"⟩, ⟨478, "DU/1994/670"⟩, ⟨478, "DU/1995/231"⟩, ⟨478, "DU/1996/640"⟩, ⟨478, "DU/1997/722"⟩, ⟨479, "DU/1994/1"⟩, ⟨479, "DU/1995/435"⟩, ⟨479, "DU/1996/34"⟩, ⟨479, "DU/1997/153"⟩, ⟨480, "DU/1997/128"⟩, ⟨480, "DU/1997/153"⟩, ⟨480, "DU/1995/1"⟩, ⟨498, "DU/1991/201"⟩, ⟨498, "DU/1991/472"⟩, ⟨498, "DU/1993/50"⟩, ⟨498, "DU/1995/1"⟩, ⟨498, "DU/1995/577"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_776

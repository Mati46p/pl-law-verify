import PlLaw.Ext

/-! DU/1997/491: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_491
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1975/105" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1983/144" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1989/139" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/472" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/183" => .uchylony
  | "DU/1993/344" => .uchylony
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/50" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/196" => .uchylony
  | "DU/1994/2" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/390" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/577" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1995/704" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/296" => .uchylony
  | "DU/1997/299" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1989/192"⟩, ⟨5, "DU/1990/206"⟩, ⟨5, "DU/1996/110"⟩, ⟨5, "DU/1996/461"⟩, ⟨13, "DU/1974/141"⟩, ⟨21, "DU/1974/141"⟩, ⟨30, "DU/1991/350"⟩, ⟨30, "DU/1992/85"⟩, ⟨30, "DU/1993/127"⟩, ⟨30, "DU/1995/25"⟩, ⟨30, "DU/1996/461"⟩, ⟨40, "DU/1974/141"⟩, ⟨49, "DU/1994/591"⟩, ⟨49, "DU/1996/110"⟩, ⟨55, "DU/1974/141"⟩, ⟨64, "DU/1993/646"⟩, ⟨64, "DU/1994/163"⟩, ⟨64, "DU/1994/419"⟩, ⟨64, "DU/1994/547"⟩, ⟨64, "DU/1994/626"⟩, ⟨64, "DU/1995/25"⟩, ⟨64, "DU/1995/654"⟩, ⟨64, "DU/1996/395"⟩, ⟨64, "DU/1996/638"⟩, ⟨64, "DU/1996/686"⟩, ⟨64, "DU/1996/776"⟩, ⟨64, "DU/1997/164"⟩, ⟨64, "DU/1994/406"⟩, ⟨64, "DU/1994/627"⟩, ⟨64, "DU/1995/433"⟩, ⟨64, "DU/1995/478"⟩, ⟨64, "DU/1995/704"⟩, ⟨64, "DU/1996/639"⟩, ⟨64, "DU/1997/44"⟩, ⟨64, "DU/1997/484"⟩, ⟨64, "DU/1991/350"⟩, ⟨64, "DU/1992/86"⟩, ⟨71, "DU/1996/496"⟩, ⟨87, "DU/1989/192"⟩, ⟨87, "DU/1990/198"⟩, ⟨87, "DU/1991/131"⟩, ⟨87, "DU/1991/335"⟩, ⟨87, "DU/1995/243"⟩, ⟨87, "DU/1996/496"⟩, ⟨89, "DU/1996/496"⟩, ⟨89, "DU/1996/622"⟩, ⟨94, "DU/1995/713"⟩, ⟨94, "DU/1997/72"⟩, ⟨100, "DU/1994/591"⟩, ⟨100, "DU/1995/601"⟩, ⟨100, "DU/1995/640"⟩, ⟨100, "DU/1996/496"⟩, ⟨100, "DU/1996/621"⟩, ⟨100, "DU/1997/348"⟩, ⟨100, "DU/1997/484"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1983/144"⟩, ⟨5, "DU/1991/422"⟩, ⟨5, "DU/1995/17"⟩, ⟨5, "DU/1975/105"⟩, ⟨30, "DU/1991/201"⟩, ⟨30, "DU/1991/472"⟩, ⟨30, "DU/1993/50"⟩, ⟨30, "DU/1995/1"⟩, ⟨30, "DU/1995/577"⟩, ⟨49, "DU/1991/408"⟩, ⟨49, "DU/1992/315"⟩, ⟨49, "DU/1995/682"⟩, ⟨64, "DU/1993/416"⟩, ⟨64, "DU/1994/602"⟩, ⟨64, "DU/1996/113"⟩, ⟨64, "DU/1997/153"⟩, ⟨64, "DU/1997/449"⟩, ⟨64, "DU/1993/482"⟩, ⟨64, "DU/1994/2"⟩, ⟨64, "DU/1994/368"⟩, ⟨64, "DU/1996/146"⟩, ⟨64, "DU/1996/405"⟩, ⟨71, "DU/1994/96"⟩, ⟨84, "DU/1994/96"⟩, ⟨87, "DU/1974/230"⟩, ⟨87, "DU/1980/6"⟩, ⟨87, "DU/1983/201"⟩, ⟨87, "DU/1989/139"⟩, ⟨87, "DU/1990/222"⟩, ⟨87, "DU/1993/183"⟩, ⟨87, "DU/1994/96"⟩, ⟨87, "DU/1997/299"⟩, ⟨89, "DU/1994/196"⟩, ⟨89, "DU/1995/446"⟩, ⟨89, "DU/1997/296"⟩, ⟨89, "DU/1980/6"⟩, ⟨93, "DU/1980/6"⟩, ⟨94, "DU/1997/369"⟩, ⟨100, "DU/1993/344"⟩, ⟨100, "DU/1994/344"⟩, ⟨100, "DU/1994/685"⟩, ⟨100, "DU/1995/390"⟩, ⟨100, "DU/1996/402"⟩, ⟨100, "DU/1996/647"⟩, ⟨100, "DU/1991/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_491

import PlLaw.Ext

/-! DU/1998/756: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_756
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/267" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/58" => .uchylony
  | "DU/1991/194" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/315" => .uchylony
  | "DU/1992/321" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/339" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/516" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/474" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/175" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/43" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/636" => .uchylony
  | "DU/1996/647" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/687" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/467" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/751" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/25" => .uchylony
  | "DU/1998/414" => .uchylony
  | "DU/1998/575" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨167, "DU/1995/426"⟩, ⟨167, "DU/1996/189"⟩, ⟨167, "DU/1996/496"⟩, ⟨167, "DU/1996/703"⟩, ⟨167, "DU/1997/349"⟩, ⟨167, "DU/1997/770"⟩, ⟨167, "DU/1997/940"⟩, ⟨168, "DU/1984/268"⟩, ⟨168, "DU/1989/190"⟩, ⟨168, "DU/1990/206"⟩, ⟨168, "DU/1990/390"⟩, ⟨168, "DU/1991/24"⟩, ⟨168, "DU/1991/350"⟩, ⟨168, "DU/1992/84"⟩, ⟨168, "DU/1996/461"⟩, ⟨168, "DU/1997/569"⟩, ⟨168, "DU/1997/725"⟩, ⟨168, "DU/1998/668"⟩, ⟨171, "DU/1998/668"⟩, ⟨171, "DU/1985/49"⟩, ⟨174, "DU/1991/464"⟩, ⟨174, "DU/1992/254"⟩, ⟨174, "DU/1994/3"⟩, ⟨174, "DU/1994/163"⟩, ⟨174, "DU/1997/272"⟩, ⟨174, "DU/1997/661"⟩, ⟨174, "DU/1997/769"⟩, ⟨174, "DU/1997/943"⟩, ⟨175, "DU/1998/668"⟩, ⟨176, "DU/1998/668"⟩, ⟨176, "DU/1991/24"⟩, ⟨181, "DU/1993/646"⟩, ⟨181, "DU/1994/163"⟩, ⟨181, "DU/1994/419"⟩, ⟨181, "DU/1994/547"⟩, ⟨181, "DU/1994/626"⟩, ⟨181, "DU/1995/25"⟩, ⟨181, "DU/1995/654"⟩, ⟨181, "DU/1996/395"⟩, ⟨181, "DU/1996/638"⟩, ⟨181, "DU/1996/686"⟩, ⟨181, "DU/1996/776"⟩, ⟨181, "DU/1997/164"⟩, ⟨181, "DU/1997/770"⟩, ⟨181, "DU/1997/776"⟩, ⟨181, "DU/1997/926"⟩, ⟨181, "DU/1997/943"⟩, ⟨181, "DU/1998/430"⟩, ⟨181, "DU/1998/471"⟩, ⟨181, "DU/1991/350"⟩, ⟨197, "DU/1994/591"⟩, ⟨197, "DU/1996/110"⟩, ⟨197, "DU/1997/661"⟩, ⟨197, "DU/1997/769"⟩, ⟨197, "DU/1997/1041"⟩, ⟨197, "DU/1998/668"⟩, ⟨200, "DU/1993/646"⟩, ⟨200, "DU/1994/163"⟩, ⟨200, "DU/1994/406"⟩, ⟨200, "DU/1994/419"⟩, ⟨200, "DU/1994/547"⟩, ⟨200, "DU/1994/627"⟩, ⟨200, "DU/1995/25"⟩, ⟨200, "DU/1995/433"⟩, ⟨200, "DU/1995/478"⟩, ⟨200, "DU/1995/654"⟩, ⟨200, "DU/1995/704"⟩, ⟨200, "DU/1996/639"⟩, ⟨200, "DU/1996/686"⟩, ⟨200, "DU/1997/44"⟩, ⟨200, "DU/1997/484"⟩, ⟨200, "DU/1997/770"⟩, ⟨200, "DU/1997/776"⟩, ⟨200, "DU/1997/926"⟩, ⟨200, "DU/1997/939"⟩, ⟨200, "DU/1998/383"⟩, ⟨200, "DU/1992/86"⟩, ⟨203, "DU/1996/496"⟩, ⟨204, "DU/1997/661"⟩, ⟨204, "DU/1997/770"⟩, ⟨204, "DU/1998/668"⟩, ⟨205, "DU/1997/681"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/468"⟩, ⟨167, "DU/1991/512"⟩, ⟨167, "DU/1994/1"⟩, ⟨167, "DU/1996/43"⟩, ⟨167, "DU/1997/153"⟩, ⟨167, "DU/1997/751"⟩, ⟨168, "DU/1982/267"⟩, ⟨168, "DU/1986/1"⟩, ⟨168, "DU/1990/58"⟩, ⟨168, "DU/1990/506"⟩, ⟨168, "DU/1991/422"⟩, ⟨168, "DU/1992/321"⟩, ⟨168, "DU/1994/339"⟩, ⟨168, "DU/1994/516"⟩, ⟨168, "DU/1995/17"⟩, ⟨168, "DU/1996/636"⟩, ⟨168, "DU/1996/687"⟩, ⟨168, "DU/1997/153"⟩, ⟨171, "DU/1998/575"⟩, ⟨174, "DU/1991/194"⟩, ⟨174, "DU/1996/175"⟩, ⟨174, "DU/1996/402"⟩, ⟨174, "DU/1997/467"⟩, ⟨174, "DU/1985/170"⟩, ⟨175, "DU/1998/414"⟩, ⟨175, "DU/1990/506"⟩, ⟨176, "DU/1998/25"⟩, ⟨181, "DU/1993/416"⟩, ⟨181, "DU/1994/602"⟩, ⟨181, "DU/1996/113"⟩, ⟨181, "DU/1997/153"⟩, ⟨181, "DU/1997/449"⟩, ⟨181, "DU/1997/538"⟩, ⟨181, "DU/1997/592"⟩, ⟨181, "DU/1997/932"⟩, ⟨181, "DU/1998/685"⟩, ⟨197, "DU/1991/408"⟩, ⟨197, "DU/1992/315"⟩, ⟨197, "DU/1995/682"⟩, ⟨200, "DU/1993/482"⟩, ⟨200, "DU/1994/2"⟩, ⟨200, "DU/1994/368"⟩, ⟨200, "DU/1994/602"⟩, ⟨200, "DU/1996/113"⟩, ⟨200, "DU/1996/146"⟩, ⟨200, "DU/1996/405"⟩, ⟨200, "DU/1997/153"⟩, ⟨200, "DU/1997/592"⟩, ⟨200, "DU/1997/685"⟩, ⟨200, "DU/1997/754"⟩, ⟨200, "DU/1997/932"⟩, ⟨200, "DU/1997/933"⟩, ⟨200, "DU/1997/945"⟩, ⟨200, "DU/1998/685"⟩, ⟨203, "DU/1995/163"⟩, ⟨203, "DU/1996/647"⟩, ⟨203, "DU/1997/883"⟩, ⟨204, "DU/1995/474"⟩, ⟨204, "DU/1996/687"⟩, ⟨204, "DU/1997/153"⟩, ⟨204, "DU/1997/591"⟩, ⟨206, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_756

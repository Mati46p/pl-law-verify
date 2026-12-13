import PlLaw.Ext

/-! DU/1997/939: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_939
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1992/359" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/486" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/592" => .uchylony
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/288" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/462" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/235" => .obowiazujacy
  | "DU/1996/245" => .uchylony
  | "DU/1996/315" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/357" => .uchylony
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/406" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/61" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/119" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/589" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨63, "DU/1960/168"⟩, ⟨70, "DU/1995/654"⟩, ⟨70, "DU/1996/32"⟩, ⟨70, "DU/1996/110"⟩, ⟨70, "DU/1996/189"⟩, ⟨70, "DU/1997/183"⟩, ⟨70, "DU/1997/769"⟩, ⟨70, "DU/1982/210"⟩, ⟨93, "DU/1995/704"⟩, ⟨93, "DU/1996/496"⟩, ⟨93, "DU/1996/561"⟩, ⟨93, "DU/1997/770"⟩, ⟨236, "DU/1996/561"⟩, ⟨236, "DU/1996/775"⟩, ⟨236, "DU/1997/184"⟩, ⟨236, "DU/1997/603"⟩, ⟨236, "DU/1997/673"⟩, ⟨236, "DU/1997/770"⟩, ⟨236, "DU/1997/926"⟩, ⟨275, "DU/1995/654"⟩, ⟨275, "DU/1997/484"⟩, ⟨275, "DU/1997/554"⟩, ⟨292, "DU/1964/296"⟩, ⟨365, "DU/1994/591"⟩, ⟨365, "DU/1997/183"⟩, ⟨365, "DU/1997/272"⟩, ⟨365, "DU/1997/554"⟩, ⟨387, "DU/1964/93"⟩, ⟨427, "DU/1964/93"⟩, ⟨436, "DU/1964/296"⟩, ⟨479, "DU/1995/59"⟩, ⟨479, "DU/1996/315"⟩, ⟨479, "DU/1997/484"⟩, ⟨479, "DU/1997/589"⟩, ⟨479, "DU/1997/770"⟩, ⟨483, "DU/1997/934"⟩, ⟨490, "DU/1997/553"⟩, ⟨490, "DU/1997/840"⟩, ⟨493, "DU/1997/555"⟩, ⟨508, "DU/1997/553"⟩, ⟨508, "DU/1997/840"⟩, ⟨572, "DU/1989/195"⟩, ⟨572, "DU/1992/368"⟩, ⟨572, "DU/1996/189"⟩, ⟨572, "DU/1997/769"⟩, ⟨572, "DU/1997/934"⟩, ⟨589, "DU/1996/406"⟩, ⟨589, "DU/1996/775"⟩, ⟨589, "DU/1997/770"⟩, ⟨620, "DU/1997/938"⟩, ⟨640, "DU/1996/475"⟩, ⟨796, "DU/1964/296"⟩, ⟨841, "DU/1993/82"⟩, ⟨841, "DU/1996/235"⟩, ⟨841, "DU/1996/496"⟩, ⟨841, "DU/1996/561"⟩, ⟨841, "DU/1997/603"⟩, ⟨855, "DU/1920/178"⟩, ⟨858, "DU/1993/646"⟩, ⟨858, "DU/1994/163"⟩, ⟨858, "DU/1994/406"⟩, ⟨858, "DU/1994/419"⟩, ⟨858, "DU/1994/547"⟩, ⟨858, "DU/1994/627"⟩, ⟨858, "DU/1995/25"⟩, ⟨858, "DU/1995/433"⟩, ⟨858, "DU/1995/478"⟩, ⟨858, "DU/1995/654"⟩, ⟨858, "DU/1995/704"⟩, ⟨858, "DU/1996/639"⟩, ⟨858, "DU/1996/686"⟩, ⟨858, "DU/1997/44"⟩, ⟨858, "DU/1997/484"⟩, ⟨858, "DU/1997/770"⟩, ⟨858, "DU/1997/776"⟩, ⟨858, "DU/1997/926"⟩, ⟨858, "DU/1992/86"⟩, ⟨862, "DU/1995/704"⟩, ⟨862, "DU/1996/496"⟩, ⟨862, "DU/1997/770"⟩, ⟨872, "DU/1993/646"⟩, ⟨872, "DU/1995/25"⟩, ⟨872, "DU/1997/770"⟩, ⟨875, "DU/1994/591"⟩, ⟨875, "DU/1997/183"⟩, ⟨875, "DU/1997/272"⟩, ⟨875, "DU/1997/554"⟩, ⟨878, "DU/1995/654"⟩, ⟨878, "DU/1996/496"⟩, ⟨878, "DU/1996/775"⟩, ⟨878, "DU/1997/507"⟩, ⟨878, "DU/1997/651"⟩, ⟨878, "DU/1997/741"⟩, ⟨883, "DU/1996/406"⟩, ⟨883, "DU/1996/775"⟩, ⟨883, "DU/1997/770"⟩, ⟨884, "DU/1993/29"⟩, ⟨884, "DU/1993/127"⟩, ⟨884, "DU/1993/646"⟩, ⟨884, "DU/1994/591"⟩, ⟨884, "DU/1995/654"⟩, ⟨884, "DU/1996/406"⟩, ⟨884, "DU/1996/496"⟩, ⟨884, "DU/1996/703"⟩, ⟨884, "DU/1997/554"⟩, ⟨884, "DU/1997/769"⟩, ⟨884, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨70, "DU/1995/288"⟩, ⟨93, "DU/1994/369"⟩, ⟨127, "DU/1997/754"⟩, ⟨275, "DU/1995/18"⟩, ⟨275, "DU/1997/119"⟩, ⟨275, "DU/1997/538"⟩, ⟨365, "DU/1997/754"⟩, ⟨365, "DU/1997/933"⟩, ⟨479, "DU/1996/402"⟩, ⟨479, "DU/1997/153"⟩, ⟨479, "DU/1997/883"⟩, ⟨640, "DU/1994/592"⟩, ⟨855, "DU/1996/245"⟩, ⟨858, "DU/1993/482"⟩, ⟨858, "DU/1994/2"⟩, ⟨858, "DU/1994/368"⟩, ⟨858, "DU/1994/602"⟩, ⟨858, "DU/1996/113"⟩, ⟨858, "DU/1996/146"⟩, ⟨858, "DU/1996/405"⟩, ⟨858, "DU/1997/153"⟩, ⟨858, "DU/1997/592"⟩, ⟨858, "DU/1997/685"⟩, ⟨858, "DU/1997/754"⟩, ⟨858, "DU/1997/932"⟩, ⟨862, "DU/1994/369"⟩, ⟨872, "DU/1993/486"⟩, ⟨872, "DU/1995/462"⟩, ⟨872, "DU/1996/357"⟩, ⟨872, "DU/1980/111"⟩, ⟨875, "DU/1997/754"⟩, ⟨875, "DU/1997/933"⟩, ⟨884, "DU/1992/359"⟩, ⟨884, "DU/1994/369"⟩, ⟨884, "DU/1995/18"⟩, ⟨884, "DU/1996/61"⟩, ⟨884, "DU/1996/357"⟩, ⟨884, "DU/1997/117"⟩, ⟨884, "DU/1997/119"⟩, ⟨884, "DU/1997/449"⟩, ⟨884, "DU/1989/21"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_939

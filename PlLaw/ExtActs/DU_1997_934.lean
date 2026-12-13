import PlLaw.Ext

/-! DU/1997/934: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_934
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/195" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/359" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/53" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/239" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/199" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/357" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/406" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/61" => .uchylony
  | "DU/1996/62" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/119" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/318" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/643" => .uchylony
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1994/591"⟩, ⟨16, "DU/1997/183"⟩, ⟨16, "DU/1997/272"⟩, ⟨16, "DU/1997/554"⟩, ⟨351, "DU/1997/770"⟩, ⟨387, "DU/1964/296"⟩, ⟨396, "DU/1993/29"⟩, ⟨396, "DU/1993/127"⟩, ⟨396, "DU/1993/646"⟩, ⟨396, "DU/1994/591"⟩, ⟨396, "DU/1995/654"⟩, ⟨396, "DU/1996/406"⟩, ⟨396, "DU/1996/496"⟩, ⟨396, "DU/1996/703"⟩, ⟨396, "DU/1997/554"⟩, ⟨396, "DU/1997/769"⟩, ⟨396, "DU/1997/926"⟩, ⟨431, "DU/1974/141"⟩, ⟨475, "DU/1996/561"⟩, ⟨475, "DU/1996/775"⟩, ⟨475, "DU/1997/184"⟩, ⟨475, "DU/1997/603"⟩, ⟨475, "DU/1997/673"⟩, ⟨475, "DU/1997/770"⟩, ⟨475, "DU/1997/926"⟩, ⟨578, "DU/1994/313"⟩, ⟨578, "DU/1994/591"⟩, ⟨578, "DU/1996/496"⟩, ⟨578, "DU/1996/703"⟩, ⟨578, "DU/1997/164"⟩, ⟨578, "DU/1997/554"⟩, ⟨714, "DU/1995/426"⟩, ⟨714, "DU/1996/189"⟩, ⟨714, "DU/1996/496"⟩, ⟨714, "DU/1996/703"⟩, ⟨714, "DU/1997/349"⟩, ⟨714, "DU/1997/770"⟩, ⟨794, "DU/1960/168"⟩, ⟨829, "DU/1964/296"⟩, ⟨870, "DU/1964/296"⟩, ⟨870, "DU/1965/113"⟩, ⟨870, "DU/1975/234"⟩, ⟨870, "DU/1982/82"⟩, ⟨870, "DU/1982/210"⟩, ⟨870, "DU/1983/33"⟩, ⟨870, "DU/1985/86"⟩, ⟨870, "DU/1987/123"⟩, ⟨870, "DU/1990/198"⟩, ⟨870, "DU/1990/306"⟩, ⟨870, "DU/1990/318"⟩, ⟨870, "DU/1991/24"⟩, ⟨870, "DU/1991/92"⟩, ⟨870, "DU/1991/496"⟩, ⟨870, "DU/1993/53"⟩, ⟨870, "DU/1995/417"⟩, ⟨870, "DU/1996/110"⟩, ⟨870, "DU/1996/189"⟩, ⟨870, "DU/1996/350"⟩, ⟨870, "DU/1996/703"⟩, ⟨870, "DU/1997/270"⟩, ⟨870, "DU/1997/348"⟩, ⟨870, "DU/1997/471"⟩, ⟨870, "DU/1997/752"⟩, ⟨870, "DU/1997/769"⟩, ⟨871, "DU/1989/195"⟩, ⟨871, "DU/1992/368"⟩, ⟨871, "DU/1996/189"⟩, ⟨871, "DU/1997/769"⟩, ⟨872, "DU/1997/272"⟩, ⟨872, "DU/1997/554"⟩, ⟨872, "DU/1997/769"⟩, ⟨873, "DU/1993/646"⟩, ⟨873, "DU/1994/163"⟩, ⟨873, "DU/1994/419"⟩, ⟨873, "DU/1994/547"⟩, ⟨873, "DU/1994/626"⟩, ⟨873, "DU/1995/25"⟩, ⟨873, "DU/1995/654"⟩, ⟨873, "DU/1996/395"⟩, ⟨873, "DU/1996/638"⟩, ⟨873, "DU/1996/686"⟩, ⟨873, "DU/1996/776"⟩, ⟨873, "DU/1997/164"⟩, ⟨873, "DU/1997/770"⟩, ⟨873, "DU/1997/776"⟩, ⟨873, "DU/1997/926"⟩, ⟨873, "DU/1991/350"⟩, ⟨886, "DU/1993/646"⟩, ⟨886, "DU/1994/163"⟩, ⟨886, "DU/1994/406"⟩, ⟨886, "DU/1994/419"⟩, ⟨886, "DU/1994/547"⟩, ⟨886, "DU/1994/627"⟩, ⟨886, "DU/1995/25"⟩, ⟨886, "DU/1995/433"⟩, ⟨886, "DU/1995/478"⟩, ⟨886, "DU/1995/654"⟩, ⟨886, "DU/1995/704"⟩, ⟨886, "DU/1996/639"⟩, ⟨886, "DU/1996/686"⟩, ⟨886, "DU/1997/44"⟩, ⟨886, "DU/1997/484"⟩, ⟨886, "DU/1997/770"⟩, ⟨886, "DU/1997/776"⟩, ⟨886, "DU/1997/926"⟩, ⟨886, "DU/1992/86"⟩, ⟨890, "DU/1994/591"⟩, ⟨890, "DU/1997/183"⟩, ⟨890, "DU/1997/272"⟩, ⟨890, "DU/1997/554"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/1997/754"⟩, ⟨16, "DU/1997/933"⟩, ⟨108, "DU/1997/932"⟩, ⟨351, "DU/1997/318"⟩, ⟨351, "DU/1997/754"⟩, ⟨351, "DU/1990/88"⟩, ⟨396, "DU/1992/359"⟩, ⟨396, "DU/1994/369"⟩, ⟨396, "DU/1995/18"⟩, ⟨396, "DU/1996/61"⟩, ⟨396, "DU/1996/357"⟩, ⟨396, "DU/1997/117"⟩, ⟨396, "DU/1997/119"⟩, ⟨396, "DU/1997/449"⟩, ⟨396, "DU/1989/21"⟩, ⟨475, "DU/1997/754"⟩, ⟨578, "DU/1994/239"⟩, ⟨578, "DU/1996/199"⟩, ⟨578, "DU/1996/357"⟩, ⟨578, "DU/1991/155"⟩, ⟨714, "DU/1991/512"⟩, ⟨714, "DU/1994/1"⟩, ⟨714, "DU/1996/43"⟩, ⟨714, "DU/1997/153"⟩, ⟨714, "DU/1997/751"⟩, ⟨870, "DU/1974/157"⟩, ⟨870, "DU/1974/231"⟩, ⟨870, "DU/1984/241"⟩, ⟨870, "DU/1988/324"⟩, ⟨870, "DU/1989/21"⟩, ⟨870, "DU/1989/175"⟩, ⟨870, "DU/1990/88"⟩, ⟨870, "DU/1990/464"⟩, ⟨870, "DU/1994/509"⟩, ⟨870, "DU/1997/643"⟩, ⟨870, "DU/1997/882"⟩, ⟨872, "DU/1996/62"⟩, ⟨872, "DU/1997/685"⟩, ⟨872, "DU/1990/344"⟩, ⟨873, "DU/1993/416"⟩, ⟨873, "DU/1994/602"⟩, ⟨873, "DU/1996/113"⟩, ⟨873, "DU/1997/153"⟩, ⟨873, "DU/1997/449"⟩, ⟨873, "DU/1997/538"⟩, ⟨873, "DU/1997/592"⟩, ⟨873, "DU/1997/932"⟩, ⟨886, "DU/1993/482"⟩, ⟨886, "DU/1994/2"⟩, ⟨886, "DU/1994/368"⟩, ⟨886, "DU/1994/602"⟩, ⟨886, "DU/1996/113"⟩, ⟨886, "DU/1996/146"⟩, ⟨886, "DU/1996/405"⟩, ⟨886, "DU/1997/153"⟩, ⟨886, "DU/1997/592"⟩, ⟨886, "DU/1997/685"⟩, ⟨886, "DU/1997/754"⟩, ⟨886, "DU/1997/932"⟩, ⟨890, "DU/1997/754"⟩, ⟨890, "DU/1997/933"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_934

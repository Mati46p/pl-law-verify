import PlLaw.Ext

/-! DU/1999/932: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_932
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1991/372" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/491" => .uchylony
  | "DU/1991/512" => .uchylony
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/598" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/165" => .uchylony
  | "DU/1994/196" => .uchylony
  | "DU/1994/2" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1995/221" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/435" => .uchylony
  | "DU/1995/446" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/43" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/493" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/296" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/495" => .uchylony
  | "DU/1997/509" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1121" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/773" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/437" => .uchylony
  | "DU/1999/484" => .obowiazujacy
  | "DU/1999/500" => .uchylony
  | "DU/1999/689" => .obowiazujacy
  | "DU/1999/775" => .uchylony
  | "DU/1999/95" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1996/496"⟩, ⟨16, "DU/1997/554"⟩, ⟨26, "DU/1992/174"⟩, ⟨26, "DU/1992/254"⟩, ⟨26, "DU/1996/56"⟩, ⟨26, "DU/1996/496"⟩, ⟨26, "DU/1997/31"⟩, ⟨26, "DU/1997/554"⟩, ⟨26, "DU/1997/770"⟩, ⟨26, "DU/1998/961"⟩, ⟨26, "DU/1998/1126"⟩, ⟨27, "DU/1997/776"⟩, ⟨27, "DU/1998/668"⟩, ⟨27, "DU/1998/887"⟩, ⟨27, "DU/1992/84"⟩, ⟨27, "DU/1996/110"⟩, ⟨36, "DU/1996/775"⟩, ⟨36, "DU/1997/673"⟩, ⟨36, "DU/1997/741"⟩, ⟨36, "DU/1997/943"⟩, ⟨52, "DU/1997/926"⟩, ⟨52, "DU/1997/1083"⟩, ⟨52, "DU/1998/668"⟩, ⟨68, "DU/1993/646"⟩, ⟨68, "DU/1994/163"⟩, ⟨68, "DU/1994/406"⟩, ⟨68, "DU/1994/419"⟩, ⟨68, "DU/1994/547"⟩, ⟨68, "DU/1994/627"⟩, ⟨68, "DU/1995/25"⟩, ⟨68, "DU/1995/433"⟩, ⟨68, "DU/1995/478"⟩, ⟨68, "DU/1995/654"⟩, ⟨68, "DU/1995/704"⟩, ⟨68, "DU/1996/639"⟩, ⟨68, "DU/1996/686"⟩, ⟨68, "DU/1997/44"⟩, ⟨68, "DU/1997/484"⟩, ⟨68, "DU/1997/770"⟩, ⟨68, "DU/1997/776"⟩, ⟨68, "DU/1997/777"⟩, ⟨68, "DU/1997/926"⟩, ⟨68, "DU/1997/939"⟩, ⟨68, "DU/1998/383"⟩, ⟨68, "DU/1998/756"⟩, ⟨68, "DU/1998/887"⟩, ⟨68, "DU/1998/931"⟩, ⟨68, "DU/1999/484"⟩, ⟨68, "DU/1999/689"⟩, ⟨68, "DU/1992/86"⟩, ⟨98, "DU/1997/770"⟩, ⟨104, "DU/1995/426"⟩, ⟨104, "DU/1996/189"⟩, ⟨104, "DU/1996/496"⟩, ⟨104, "DU/1996/703"⟩, ⟨104, "DU/1997/349"⟩, ⟨104, "DU/1997/770"⟩, ⟨104, "DU/1997/940"⟩, ⟨104, "DU/1998/756"⟩, ⟨108, "DU/1996/561"⟩, ⟨108, "DU/1996/775"⟩, ⟨108, "DU/1997/184"⟩, ⟨108, "DU/1997/603"⟩, ⟨108, "DU/1997/673"⟩, ⟨108, "DU/1997/770"⟩, ⟨108, "DU/1997/926"⟩, ⟨108, "DU/1998/668"⟩, ⟨108, "DU/1999/400"⟩, ⟨109, "DU/1996/775"⟩, ⟨109, "DU/1997/770"⟩, ⟨110, "DU/1996/496"⟩, ⟨110, "DU/1996/622"⟩, ⟨110, "DU/1997/770"⟩, ⟨110, "DU/1998/668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/1993/598"⟩, ⟨16, "DU/1997/1026"⟩, ⟨16, "DU/1999/775"⟩, ⟨26, "DU/1992/16"⟩, ⟨26, "DU/1994/165"⟩, ⟨26, "DU/1996/44"⟩, ⟨26, "DU/1997/153"⟩, ⟨26, "DU/1997/495"⟩, ⟨26, "DU/1997/944"⟩, ⟨26, "DU/1998/1114"⟩, ⟨26, "DU/1999/500"⟩, ⟨26, "DU/1967/220"⟩, ⟨27, "DU/1994/1"⟩, ⟨27, "DU/1995/435"⟩, ⟨27, "DU/1996/34"⟩, ⟨27, "DU/1997/153"⟩, ⟨27, "DU/1990/19"⟩, ⟨27, "DU/1990/59"⟩, ⟨27, "DU/1990/298"⟩, ⟨27, "DU/1991/372"⟩, ⟨27, "DU/1991/457"⟩, ⟨27, "DU/1991/491"⟩, ⟨36, "DU/1996/493"⟩, ⟨36, "DU/1998/1014"⟩, ⟨52, "DU/1999/95"⟩, ⟨68, "DU/1993/482"⟩, ⟨68, "DU/1994/2"⟩, ⟨68, "DU/1994/368"⟩, ⟨68, "DU/1994/602"⟩, ⟨68, "DU/1996/113"⟩, ⟨68, "DU/1996/146"⟩, ⟨68, "DU/1996/405"⟩, ⟨68, "DU/1997/153"⟩, ⟨68, "DU/1997/592"⟩, ⟨68, "DU/1997/685"⟩, ⟨68, "DU/1997/754"⟩, ⟨68, "DU/1997/932"⟩, ⟨68, "DU/1997/933"⟩, ⟨68, "DU/1997/945"⟩, ⟨68, "DU/1998/685"⟩, ⟨68, "DU/1998/1112"⟩, ⟨68, "DU/1998/1121"⟩, ⟨98, "DU/1995/2"⟩, ⟨98, "DU/1995/221"⟩, ⟨98, "DU/1998/1112"⟩, ⟨104, "DU/1991/512"⟩, ⟨104, "DU/1994/1"⟩, ⟨104, "DU/1996/43"⟩, ⟨104, "DU/1997/153"⟩, ⟨104, "DU/1997/751"⟩, ⟨108, "DU/1997/945"⟩, ⟨109, "DU/1996/405"⟩, ⟨109, "DU/1997/509"⟩, ⟨110, "DU/1994/196"⟩, ⟨110, "DU/1995/446"⟩, ⟨110, "DU/1997/296"⟩, ⟨110, "DU/1997/592"⟩, ⟨110, "DU/1997/885"⟩, ⟨110, "DU/1980/6"⟩, ⟨111, "DU/1998/773"⟩, ⟨111, "DU/1999/437"⟩, ⟨111, "DU/1994/344"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_932

import PlLaw.Ext

/-! DU/1997/777: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_777
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1986/88" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1989/57" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/6" => .obowiazujacy
  | "DU/1991/80" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/645" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/474" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/488" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/675" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/699" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/1991/329"⟩, ⟨19, "DU/1991/444"⟩, ⟨19, "DU/1991/464"⟩, ⟨19, "DU/1993/82"⟩, ⟨19, "DU/1993/280"⟩, ⟨19, "DU/1994/3"⟩, ⟨19, "DU/1994/547"⟩, ⟨19, "DU/1995/791"⟩, ⟨19, "DU/1996/496"⟩, ⟨19, "DU/1996/561"⟩, ⟨19, "DU/1996/775"⟩, ⟨19, "DU/1997/272"⟩, ⟨19, "DU/1981/122"⟩, ⟨20, "DU/1981/123"⟩, ⟨20, "DU/1987/181"⟩, ⟨20, "DU/1990/99"⟩, ⟨20, "DU/1991/6"⟩, ⟨20, "DU/1996/110"⟩, ⟨20, "DU/1996/561"⟩, ⟨20, "DU/1997/272"⟩, ⟨50, "DU/1991/329"⟩, ⟨50, "DU/1991/444"⟩, ⟨50, "DU/1991/464"⟩, ⟨50, "DU/1993/82"⟩, ⟨50, "DU/1993/280"⟩, ⟨50, "DU/1994/3"⟩, ⟨50, "DU/1994/547"⟩, ⟨50, "DU/1995/791"⟩, ⟨50, "DU/1996/496"⟩, ⟨50, "DU/1996/561"⟩, ⟨50, "DU/1996/775"⟩, ⟨50, "DU/1997/272"⟩, ⟨50, "DU/1981/122"⟩, ⟨51, "DU/1993/646"⟩, ⟨51, "DU/1994/163"⟩, ⟨51, "DU/1994/406"⟩, ⟨51, "DU/1994/419"⟩, ⟨51, "DU/1994/547"⟩, ⟨51, "DU/1994/627"⟩, ⟨51, "DU/1995/25"⟩, ⟨51, "DU/1995/433"⟩, ⟨51, "DU/1995/478"⟩, ⟨51, "DU/1995/654"⟩, ⟨51, "DU/1995/704"⟩, ⟨51, "DU/1996/639"⟩, ⟨51, "DU/1996/686"⟩, ⟨51, "DU/1997/44"⟩, ⟨51, "DU/1997/484"⟩, ⟨51, "DU/1997/770"⟩, ⟨51, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/1991/80"⟩, ⟨19, "DU/1994/368"⟩, ⟨19, "DU/1995/2"⟩, ⟨19, "DU/1995/474"⟩, ⟨19, "DU/1996/405"⟩, ⟨19, "DU/1997/675"⟩, ⟨19, "DU/1997/699"⟩, ⟨20, "DU/1986/88"⟩, ⟨20, "DU/1989/57"⟩, ⟨50, "DU/1991/80"⟩, ⟨50, "DU/1994/368"⟩, ⟨50, "DU/1995/2"⟩, ⟨50, "DU/1995/474"⟩, ⟨50, "DU/1996/405"⟩, ⟨50, "DU/1997/675"⟩, ⟨50, "DU/1997/699"⟩, ⟨51, "DU/1993/482"⟩, ⟨51, "DU/1994/2"⟩, ⟨51, "DU/1994/368"⟩, ⟨51, "DU/1994/602"⟩, ⟨51, "DU/1996/113"⟩, ⟨51, "DU/1996/146"⟩, ⟨51, "DU/1996/405"⟩, ⟨51, "DU/1997/153"⟩, ⟨51, "DU/1997/592"⟩, ⟨51, "DU/1997/685"⟩, ⟨51, "DU/1997/754"⟩, ⟨54, "DU/1994/344"⟩, ⟨54, "DU/1994/645"⟩, ⟨54, "DU/1995/488"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_777

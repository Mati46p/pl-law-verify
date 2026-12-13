import PlLaw.Ext

/-! DU/1999/484: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_484
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/111" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1991/194" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/299" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/504" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/175" => .uchylony
  | "DU/1996/268" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1079" => .obowiazujacy
  | "DU/1997/143" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/467" => .uchylony
  | "DU/1997/469" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/504"⟩, ⟨0, "DU/1996/268"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1996/775"⟩, ⟨0, "DU/1997/349"⟩, ⟨0, "DU/1997/484"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1991/464"⟩, ⟨21, "DU/1997/926"⟩, ⟨63, "DU/1991/464"⟩, ⟨63, "DU/1992/254"⟩, ⟨63, "DU/1994/3"⟩, ⟨63, "DU/1994/163"⟩, ⟨63, "DU/1997/272"⟩, ⟨63, "DU/1997/661"⟩, ⟨63, "DU/1997/769"⟩, ⟨63, "DU/1997/943"⟩, ⟨63, "DU/1998/756"⟩, ⟨63, "DU/1998/1118"⟩, ⟨69, "DU/1991/444"⟩, ⟨69, "DU/1992/85"⟩, ⟨69, "DU/1992/254"⟩, ⟨69, "DU/1994/3"⟩, ⟨69, "DU/1994/627"⟩, ⟨69, "DU/1995/713"⟩, ⟨69, "DU/1996/409"⟩, ⟨69, "DU/1997/349"⟩, ⟨69, "DU/1997/770"⟩, ⟨69, "DU/1997/1079"⟩, ⟨69, "DU/1998/668"⟩, ⟨70, "DU/1993/646"⟩, ⟨70, "DU/1994/163"⟩, ⟨70, "DU/1994/406"⟩, ⟨70, "DU/1994/419"⟩, ⟨70, "DU/1994/547"⟩, ⟨70, "DU/1994/627"⟩, ⟨70, "DU/1995/25"⟩, ⟨70, "DU/1995/433"⟩, ⟨70, "DU/1995/478"⟩, ⟨70, "DU/1995/654"⟩, ⟨70, "DU/1995/704"⟩, ⟨70, "DU/1996/639"⟩, ⟨70, "DU/1996/686"⟩, ⟨70, "DU/1997/44"⟩, ⟨70, "DU/1997/484"⟩, ⟨70, "DU/1997/770"⟩, ⟨70, "DU/1997/776"⟩, ⟨70, "DU/1997/926"⟩, ⟨70, "DU/1997/939"⟩, ⟨70, "DU/1998/383"⟩, ⟨70, "DU/1998/756"⟩, ⟨70, "DU/1998/887"⟩, ⟨70, "DU/1998/931"⟩, ⟨70, "DU/1992/86"⟩, ⟨71, "DU/1997/943"⟩, ⟨72, "DU/1997/741"⟩, ⟨72, "DU/1998/668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1995/299"⟩, ⟨21, "DU/1980/111"⟩, ⟨63, "DU/1991/194"⟩, ⟨63, "DU/1996/175"⟩, ⟨63, "DU/1996/402"⟩, ⟨63, "DU/1997/467"⟩, ⟨63, "DU/1985/170"⟩, ⟨66, "DU/1997/143"⟩, ⟨66, "DU/1998/1063"⟩, ⟨66, "DU/1991/253"⟩, ⟨70, "DU/1993/482"⟩, ⟨70, "DU/1994/2"⟩, ⟨70, "DU/1994/368"⟩, ⟨70, "DU/1994/602"⟩, ⟨70, "DU/1996/113"⟩, ⟨70, "DU/1996/146"⟩, ⟨70, "DU/1996/405"⟩, ⟨70, "DU/1997/153"⟩, ⟨70, "DU/1997/592"⟩, ⟨70, "DU/1997/685"⟩, ⟨70, "DU/1997/754"⟩, ⟨70, "DU/1997/932"⟩, ⟨70, "DU/1997/933"⟩, ⟨70, "DU/1997/945"⟩, ⟨70, "DU/1998/685"⟩, ⟨70, "DU/1998/1112"⟩, ⟨71, "DU/1997/469"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_484

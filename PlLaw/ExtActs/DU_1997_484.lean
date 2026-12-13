import PlLaw.Ext

/-! DU/1997/484: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_484
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1989/22" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/360" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/344" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/600" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/473" => .obowiazujacy
  | "DU/1994/496" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1994/703" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/299" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/504" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/641" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/692" => .uchylony
  | "DU/1995/704" => .obowiazujacy
  | "DU/1995/794" => .uchylony
  | "DU/1996/113" => .uchylony
  | "DU/1996/146" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/268" => .obowiazujacy
  | "DU/1996/315" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/493" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1996/774" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/106" => .uchylony
  | "DU/1997/119" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/1996/496"⟩, ⟨29, "DU/1994/591"⟩, ⟨29, "DU/1995/601"⟩, ⟨29, "DU/1995/640"⟩, ⟨29, "DU/1996/496"⟩, ⟨29, "DU/1996/621"⟩, ⟨29, "DU/1997/348"⟩, ⟨30, "DU/1995/574"⟩, ⟨31, "DU/1996/561"⟩, ⟨31, "DU/1996/775"⟩, ⟨31, "DU/1997/184"⟩, ⟨114, "DU/1996/775"⟩, ⟨178, "DU/1992/78"⟩, ⟨178, "DU/1993/127"⟩, ⟨178, "DU/1995/426"⟩, ⟨178, "DU/1996/189"⟩, ⟨178, "DU/1996/680"⟩, ⟨178, "DU/1966/151"⟩, ⟨190, "DU/1994/591"⟩, ⟨190, "DU/1995/601"⟩, ⟨190, "DU/1995/640"⟩, ⟨190, "DU/1996/496"⟩, ⟨190, "DU/1996/621"⟩, ⟨190, "DU/1997/348"⟩, ⟨201, "DU/1995/601"⟩, ⟨201, "DU/1996/704"⟩, ⟨205, "DU/1994/398"⟩, ⟨205, "DU/1997/154"⟩, ⟨206, "DU/1995/504"⟩, ⟨206, "DU/1996/268"⟩, ⟨206, "DU/1996/496"⟩, ⟨206, "DU/1996/775"⟩, ⟨206, "DU/1997/349"⟩, ⟨206, "DU/1991/464"⟩, ⟨207, "DU/1994/473"⟩, ⟨207, "DU/1997/255"⟩, ⟨208, "DU/1993/646"⟩, ⟨208, "DU/1994/163"⟩, ⟨208, "DU/1994/406"⟩, ⟨208, "DU/1994/419"⟩, ⟨208, "DU/1994/547"⟩, ⟨208, "DU/1994/627"⟩, ⟨208, "DU/1995/25"⟩, ⟨208, "DU/1995/433"⟩, ⟨208, "DU/1995/478"⟩, ⟨208, "DU/1995/654"⟩, ⟨208, "DU/1995/704"⟩, ⟨208, "DU/1996/639"⟩, ⟨208, "DU/1996/686"⟩, ⟨208, "DU/1997/44"⟩, ⟨208, "DU/1992/86"⟩, ⟨209, "DU/1995/654"⟩, ⟨210, "DU/1993/29"⟩, ⟨210, "DU/1994/591"⟩, ⟨210, "DU/1996/496"⟩, ⟨211, "DU/1995/59"⟩, ⟨211, "DU/1996/315"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/1994/703"⟩, ⟨23, "DU/1995/641"⟩, ⟨23, "DU/1997/449"⟩, ⟨29, "DU/1993/344"⟩, ⟨29, "DU/1994/344"⟩, ⟨29, "DU/1994/685"⟩, ⟨29, "DU/1995/390"⟩, ⟨29, "DU/1996/402"⟩, ⟨29, "DU/1996/647"⟩, ⟨29, "DU/1991/18"⟩, ⟨30, "DU/1995/420"⟩, ⟨114, "DU/1996/493"⟩, ⟨178, "DU/1991/161"⟩, ⟨178, "DU/1995/692"⟩, ⟨190, "DU/1993/344"⟩, ⟨190, "DU/1994/344"⟩, ⟨190, "DU/1994/685"⟩, ⟨190, "DU/1995/390"⟩, ⟨190, "DU/1996/402"⟩, ⟨190, "DU/1996/647"⟩, ⟨190, "DU/1991/18"⟩, ⟨201, "DU/1993/600"⟩, ⟨201, "DU/1994/509"⟩, ⟨201, "DU/1995/794"⟩, ⟨201, "DU/1996/774"⟩, ⟨205, "DU/1994/496"⟩, ⟨206, "DU/1995/299"⟩, ⟨207, "DU/1994/2"⟩, ⟨207, "DU/1994/369"⟩, ⟨208, "DU/1993/482"⟩, ⟨208, "DU/1994/2"⟩, ⟨208, "DU/1994/368"⟩, ⟨208, "DU/1994/602"⟩, ⟨208, "DU/1996/113"⟩, ⟨208, "DU/1996/146"⟩, ⟨208, "DU/1996/405"⟩, ⟨208, "DU/1997/153"⟩, ⟨209, "DU/1995/18"⟩, ⟨209, "DU/1997/119"⟩, ⟨210, "DU/1992/360"⟩, ⟨210, "DU/1994/2"⟩, ⟨210, "DU/1994/369"⟩, ⟨210, "DU/1994/703"⟩, ⟨210, "DU/1989/22"⟩, ⟨211, "DU/1996/402"⟩, ⟨211, "DU/1997/153"⟩, ⟨213, "DU/1997/106"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_484

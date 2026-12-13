import PlLaw.Ext

/-! DU/1998/930: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_930
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/264" => .uchylony
  | "DU/1997/449" => .uchylony
  | "DU/1997/538" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1993/646"⟩, ⟨9, "DU/1994/163"⟩, ⟨9, "DU/1994/419"⟩, ⟨9, "DU/1994/547"⟩, ⟨9, "DU/1994/626"⟩, ⟨9, "DU/1995/25"⟩, ⟨9, "DU/1995/654"⟩, ⟨9, "DU/1996/395"⟩, ⟨9, "DU/1996/638"⟩, ⟨9, "DU/1996/686"⟩, ⟨9, "DU/1996/776"⟩, ⟨9, "DU/1997/164"⟩, ⟨9, "DU/1997/770"⟩, ⟨9, "DU/1997/776"⟩, ⟨9, "DU/1997/926"⟩, ⟨9, "DU/1997/943"⟩, ⟨9, "DU/1998/430"⟩, ⟨9, "DU/1998/471"⟩, ⟨9, "DU/1998/756"⟩, ⟨9, "DU/1998/887"⟩, ⟨9, "DU/1991/350"⟩, ⟨400, "DU/1993/646"⟩, ⟨400, "DU/1994/163"⟩, ⟨400, "DU/1994/419"⟩, ⟨400, "DU/1994/547"⟩, ⟨400, "DU/1994/626"⟩, ⟨400, "DU/1995/25"⟩, ⟨400, "DU/1995/654"⟩, ⟨400, "DU/1996/395"⟩, ⟨400, "DU/1996/638"⟩, ⟨400, "DU/1996/686"⟩, ⟨400, "DU/1996/776"⟩, ⟨400, "DU/1997/164"⟩, ⟨400, "DU/1997/770"⟩, ⟨400, "DU/1997/776"⟩, ⟨400, "DU/1997/926"⟩, ⟨400, "DU/1997/943"⟩, ⟨400, "DU/1998/430"⟩, ⟨400, "DU/1998/471"⟩, ⟨400, "DU/1998/756"⟩, ⟨400, "DU/1998/887"⟩, ⟨400, "DU/1991/350"⟩, ⟨401, "DU/1998/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1993/416"⟩, ⟨9, "DU/1994/602"⟩, ⟨9, "DU/1996/113"⟩, ⟨9, "DU/1997/153"⟩, ⟨9, "DU/1997/449"⟩, ⟨9, "DU/1997/538"⟩, ⟨9, "DU/1997/592"⟩, ⟨9, "DU/1997/932"⟩, ⟨9, "DU/1998/685"⟩, ⟨11, "DU/1997/264"⟩, ⟨400, "DU/1993/416"⟩, ⟨400, "DU/1994/602"⟩, ⟨400, "DU/1996/113"⟩, ⟨400, "DU/1997/153"⟩, ⟨400, "DU/1997/449"⟩, ⟨400, "DU/1997/538"⟩, ⟨400, "DU/1997/592"⟩, ⟨400, "DU/1997/932"⟩, ⟨400, "DU/1997/933"⟩, ⟨400, "DU/1998/685"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_930

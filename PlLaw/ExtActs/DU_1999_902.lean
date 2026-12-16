import PlLaw.Ext

/-! DU/1999/902: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_902
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/681" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/538" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/1998/685" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/689" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/537"⟩, ⟨0, "DU/1995/681"⟩, ⟨0, "DU/1998/1118"⟩, ⟨15, "DU/1993/646"⟩, ⟨15, "DU/1994/163"⟩, ⟨15, "DU/1994/419"⟩, ⟨15, "DU/1994/547"⟩, ⟨15, "DU/1994/626"⟩, ⟨15, "DU/1995/25"⟩, ⟨15, "DU/1995/654"⟩, ⟨15, "DU/1996/395"⟩, ⟨15, "DU/1996/638"⟩, ⟨15, "DU/1996/686"⟩, ⟨15, "DU/1996/776"⟩, ⟨15, "DU/1997/164"⟩, ⟨15, "DU/1997/770"⟩, ⟨15, "DU/1997/776"⟩, ⟨15, "DU/1997/926"⟩, ⟨15, "DU/1997/943"⟩, ⟨15, "DU/1998/430"⟩, ⟨15, "DU/1998/471"⟩, ⟨15, "DU/1998/756"⟩, ⟨15, "DU/1998/887"⟩, ⟨15, "DU/1998/930"⟩, ⟨15, "DU/1999/689"⟩, ⟨15, "DU/1999/801"⟩, ⟨15, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/1993/416"⟩, ⟨15, "DU/1994/602"⟩, ⟨15, "DU/1996/113"⟩, ⟨15, "DU/1997/153"⟩, ⟨15, "DU/1997/449"⟩, ⟨15, "DU/1997/538"⟩, ⟨15, "DU/1997/592"⟩, ⟨15, "DU/1997/932"⟩, ⟨15, "DU/1997/933"⟩, ⟨15, "DU/1998/685"⟩, ⟨15, "DU/1998/1121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_902

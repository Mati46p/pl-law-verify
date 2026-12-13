import PlLaw.Ext

/-! DU/1997/164: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_164
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/32" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1992/229" => .uchylony
  | "DU/1992/443" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1993/416" => .uchylony
  | "DU/1993/583" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/239" => .uchylony
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1995/154" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/473" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/681" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/199" => .uchylony
  | "DU/1996/357" => .uchylony
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/636" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/687" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/776" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1992/84"⟩, ⟨10, "DU/1993/602"⟩, ⟨10, "DU/1994/385"⟩, ⟨10, "DU/1995/473"⟩, ⟨10, "DU/1995/681"⟩, ⟨10, "DU/1996/395"⟩, ⟨10, "DU/1996/461"⟩, ⟨13, "DU/1994/385"⟩, ⟨95, "DU/1994/313"⟩, ⟨95, "DU/1994/591"⟩, ⟨95, "DU/1996/496"⟩, ⟨95, "DU/1996/703"⟩, ⟨98, "DU/1993/646"⟩, ⟨98, "DU/1994/163"⟩, ⟨98, "DU/1994/419"⟩, ⟨98, "DU/1994/547"⟩, ⟨98, "DU/1994/626"⟩, ⟨98, "DU/1995/25"⟩, ⟨98, "DU/1995/654"⟩, ⟨98, "DU/1996/395"⟩, ⟨98, "DU/1996/638"⟩, ⟨98, "DU/1996/686"⟩, ⟨98, "DU/1996/776"⟩, ⟨98, "DU/1991/350"⟩, ⟨101, "DU/1992/84"⟩, ⟨101, "DU/1993/602"⟩, ⟨101, "DU/1994/385"⟩, ⟨101, "DU/1995/473"⟩, ⟨101, "DU/1995/681"⟩, ⟨101, "DU/1996/395"⟩, ⟨101, "DU/1996/461"⟩, ⟨102, "DU/1994/385"⟩, ⟨105, "DU/1994/385"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1992/229"⟩, ⟨6, "DU/1992/443"⟩, ⟨10, "DU/1991/450"⟩, ⟨10, "DU/1993/583"⟩, ⟨10, "DU/1995/17"⟩, ⟨10, "DU/1996/636"⟩, ⟨10, "DU/1996/687"⟩, ⟨11, "DU/1991/450"⟩, ⟨12, "DU/1995/154"⟩, ⟨12, "DU/1983/32"⟩, ⟨95, "DU/1994/239"⟩, ⟨95, "DU/1996/199"⟩, ⟨95, "DU/1996/357"⟩, ⟨95, "DU/1991/155"⟩, ⟨98, "DU/1993/416"⟩, ⟨98, "DU/1994/602"⟩, ⟨98, "DU/1996/113"⟩, ⟨101, "DU/1991/450"⟩, ⟨101, "DU/1993/583"⟩, ⟨101, "DU/1995/17"⟩, ⟨101, "DU/1996/636"⟩, ⟨101, "DU/1996/687"⟩, ⟨102, "DU/1993/202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_164

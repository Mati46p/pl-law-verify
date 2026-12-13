import PlLaw.Ext

/-! DU/1996/395: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_395
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/583" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1995/17" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/473" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/681" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/1960/168"⟩, ⟨29, "DU/1993/646"⟩, ⟨29, "DU/1994/163"⟩, ⟨29, "DU/1994/419"⟩, ⟨29, "DU/1994/547"⟩, ⟨29, "DU/1994/626"⟩, ⟨29, "DU/1995/25"⟩, ⟨29, "DU/1995/654"⟩, ⟨29, "DU/1991/350"⟩, ⟨30, "DU/1992/84"⟩, ⟨30, "DU/1993/602"⟩, ⟨30, "DU/1994/385"⟩, ⟨30, "DU/1995/473"⟩, ⟨30, "DU/1995/681"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨29, "DU/1993/416"⟩, ⟨29, "DU/1994/602"⟩, ⟨29, "DU/1996/113"⟩, ⟨30, "DU/1991/450"⟩, ⟨30, "DU/1993/583"⟩, ⟨30, "DU/1995/17"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_395

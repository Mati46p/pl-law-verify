import PlLaw.Ext

/-! DU/1997/725: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_725
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/267" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/58" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1992/321" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/583" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | "DU/1994/339" => .uchylony
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/516" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/473" => .obowiazujacy
  | "DU/1995/681" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/636" => .uchylony
  | "DU/1996/687" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/676" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/351"⟩, ⟨0, "DU/1994/414"⟩, ⟨0, "DU/1996/496"⟩, ⟨42, "DU/1984/268"⟩, ⟨42, "DU/1989/190"⟩, ⟨42, "DU/1990/206"⟩, ⟨42, "DU/1990/390"⟩, ⟨42, "DU/1991/24"⟩, ⟨42, "DU/1991/350"⟩, ⟨42, "DU/1992/84"⟩, ⟨42, "DU/1996/461"⟩, ⟨42, "DU/1997/569"⟩, ⟨43, "DU/1992/84"⟩, ⟨43, "DU/1993/602"⟩, ⟨43, "DU/1994/385"⟩, ⟨43, "DU/1995/473"⟩, ⟨43, "DU/1995/681"⟩, ⟨43, "DU/1996/395"⟩, ⟨43, "DU/1996/461"⟩, ⟨43, "DU/1997/164"⟩, ⟨45, "DU/1991/351"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1994/96"⟩, ⟨42, "DU/1982/267"⟩, ⟨42, "DU/1986/1"⟩, ⟨42, "DU/1990/58"⟩, ⟨42, "DU/1990/506"⟩, ⟨42, "DU/1991/422"⟩, ⟨42, "DU/1991/450"⟩, ⟨42, "DU/1992/321"⟩, ⟨42, "DU/1994/339"⟩, ⟨42, "DU/1994/516"⟩, ⟨42, "DU/1995/17"⟩, ⟨42, "DU/1996/636"⟩, ⟨42, "DU/1996/687"⟩, ⟨42, "DU/1997/153"⟩, ⟨43, "DU/1991/450"⟩, ⟨43, "DU/1993/583"⟩, ⟨43, "DU/1995/17"⟩, ⟨43, "DU/1996/636"⟩, ⟨43, "DU/1996/687"⟩, ⟨43, "DU/1997/676"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_725

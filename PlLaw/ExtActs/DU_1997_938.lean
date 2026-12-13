import PlLaw.Ext

/-! DU/1997/938: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_938
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/22" => .uchylony
  | "DU/1992/322" => .uchylony
  | "DU/1992/360" => .uchylony
  | "DU/1993/29" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/703" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨52, "DU/1974/141"⟩, ⟨153, "DU/1997/939"⟩, ⟨276, "DU/1964/296"⟩, ⟨326, "DU/1993/29"⟩, ⟨326, "DU/1994/591"⟩, ⟨326, "DU/1996/496"⟩, ⟨326, "DU/1997/484"⟩, ⟨326, "DU/1997/740"⟩, ⟨326, "DU/1997/770"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨320, "DU/1992/322"⟩, ⟨326, "DU/1992/360"⟩, ⟨326, "DU/1994/2"⟩, ⟨326, "DU/1994/369"⟩, ⟨326, "DU/1994/703"⟩, ⟨326, "DU/1989/22"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_938

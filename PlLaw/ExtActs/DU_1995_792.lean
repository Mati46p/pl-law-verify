import PlLaw.Ext

/-! DU/1995/792: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_792
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/21" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1991/330" => .uchylony
  | "DU/1992/200" => .uchylony
  | "DU/1992/359" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/201" => .uchylony
  | "DU/1993/202" => .uchylony
  | "DU/1993/21" => .uchylony
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/17" => .obowiazujacy
  | "DU/1994/369" => .uchylony
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/701" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1994/385"⟩, ⟨20, "DU/1993/29"⟩, ⟨20, "DU/1993/127"⟩, ⟨20, "DU/1993/646"⟩, ⟨20, "DU/1994/591"⟩, ⟨20, "DU/1995/654"⟩, ⟨21, "DU/1994/17"⟩, ⟨21, "DU/1994/591"⟩, ⟨21, "DU/1995/478"⟩, ⟨21, "DU/1995/574"⟩, ⟨22, "DU/1993/34"⟩, ⟨22, "DU/1995/335"⟩, ⟨22, "DU/1995/701"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/1993/202"⟩, ⟨20, "DU/1992/359"⟩, ⟨20, "DU/1994/369"⟩, ⟨20, "DU/1995/18"⟩, ⟨20, "DU/1989/21"⟩, ⟨21, "DU/1990/344"⟩, ⟨21, "DU/1993/21"⟩, ⟨21, "DU/1993/201"⟩, ⟨23, "DU/1991/330"⟩, ⟨23, "DU/1992/200"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_792

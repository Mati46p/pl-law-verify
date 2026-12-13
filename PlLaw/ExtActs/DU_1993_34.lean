import PlLaw.Ext

/-! DU/1993/34: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_34
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/524" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1960/307" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/84" => .obowiazujacy
  | "DU/1984/275" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/127" => .uchylony
  | "DU/1991/287" => .obowiazujacy
  | "DU/1991/293" => .uchylony
  | "DU/1991/420" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/451" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨265, "DU/1960/168"⟩, ⟨328, "DU/1960/168"⟩, ⟨349, "DU/1964/296"⟩, ⟨350, "DU/1960/168"⟩, ⟨353, "DU/1982/84"⟩, ⟨353, "DU/1993/22"⟩, ⟨354, "DU/1989/154"⟩, ⟨354, "DU/1990/321"⟩, ⟨354, "DU/1991/425"⟩, ⟨354, "DU/1991/459"⟩, ⟨358, "DU/1989/155"⟩, ⟨358, "DU/1990/321"⟩, ⟨358, "DU/1991/425"⟩, ⟨362, "DU/1991/287"⟩, ⟨362, "DU/1991/425"⟩, ⟨384, "DU/1991/464"⟩, ⟨386, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨352, "DU/1950/524"⟩, ⟨352, "DU/1991/420"⟩, ⟨354, "DU/1990/297"⟩, ⟨354, "DU/1990/504"⟩, ⟨358, "DU/1990/297"⟩, ⟨358, "DU/1990/504"⟩, ⟨359, "DU/1990/504"⟩, ⟨359, "DU/1991/293"⟩, ⟨359, "DU/1991/451"⟩, ⟨384, "DU/1991/127"⟩, ⟨384, "DU/1991/446"⟩, ⟨384, "DU/1985/99"⟩, ⟨401, "DU/1960/307"⟩, ⟨401, "DU/1984/275"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_34

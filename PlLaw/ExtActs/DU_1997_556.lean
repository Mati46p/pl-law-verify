import PlLaw.Ext

/-! DU/1997/556: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_556
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1969/96" => .uchylony
  | "DU/1969/97" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1982/273" => .uchylony
  | "DU/1983/203" => .obowiazujacy
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/422" => .obowiazujacy
  | "DU/1991/371" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1994/332" => .uchylony
  | "DU/1994/615" => .uchylony
  | "DU/1995/443" => .obowiazujacy
  | "DU/1995/444" => .uchylony
  | "DU/1995/475" => .obowiazujacy
  | "DU/1996/720" => .obowiazujacy
  | "DU/1996/757" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/441" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/485" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1982/124"⟩, ⟨3, "DU/1983/203"⟩, ⟨3, "DU/1985/100"⟩, ⟨3, "DU/1987/123"⟩, ⟨3, "DU/1988/135"⟩, ⟨3, "DU/1989/154"⟩, ⟨3, "DU/1989/180"⟩, ⟨3, "DU/1990/198"⟩, ⟨3, "DU/1990/251"⟩, ⟨3, "DU/1990/306"⟩, ⟨3, "DU/1990/422"⟩, ⟨3, "DU/1991/371"⟩, ⟨3, "DU/1992/101"⟩, ⟨3, "DU/1995/443"⟩, ⟨3, "DU/1995/475"⟩, ⟨3, "DU/1996/720"⟩, ⟨3, "DU/1997/31"⟩, ⟨3, "DU/1997/441"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1969/96"⟩, ⟨3, "DU/1982/273"⟩, ⟨3, "DU/1985/138"⟩, ⟨3, "DU/1991/442"⟩, ⟨3, "DU/1994/332"⟩, ⟨3, "DU/1994/615"⟩, ⟨3, "DU/1995/444"⟩, ⟨3, "DU/1996/757"⟩, ⟨3, "DU/1997/449"⟩, ⟨3, "DU/1997/485"⟩, ⟨3, "DU/1969/97"⟩, ⟨3, "DU/1982/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_556

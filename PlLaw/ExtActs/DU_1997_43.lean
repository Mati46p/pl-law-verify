import PlLaw.Ext

/-! DU/1997/43: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_43
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/541" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/151" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1992/20" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1993/344" => .uchylony
  | "DU/1994/285" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/471" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1996/102" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/74" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1996/261"⟩, ⟨2, "DU/1996/496"⟩, ⟨2, "DU/1996/622"⟩, ⟨2, "DU/1990/95"⟩, ⟨16, "DU/1994/591"⟩, ⟨16, "DU/1995/601"⟩, ⟨16, "DU/1995/640"⟩, ⟨16, "DU/1996/496"⟩, ⟨19, "DU/1990/253"⟩, ⟨33, "DU/1964/93"⟩, ⟨69, "DU/1996/561"⟩, ⟨69, "DU/1996/775"⟩, ⟨81, "DU/1996/261"⟩, ⟨81, "DU/1996/496"⟩, ⟨81, "DU/1996/622"⟩, ⟨81, "DU/1990/95"⟩, ⟨85, "DU/1990/253"⟩, ⟨86, "DU/1990/191"⟩, ⟨86, "DU/1990/253"⟩, ⟨86, "DU/1990/541"⟩, ⟨86, "DU/1991/151"⟩, ⟨86, "DU/1992/20"⟩, ⟨86, "DU/1993/180"⟩, ⟨86, "DU/1994/3"⟩, ⟨86, "DU/1994/285"⟩, ⟨86, "DU/1996/102"⟩, ⟨86, "DU/1996/496"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1996/74"⟩, ⟨16, "DU/1993/344"⟩, ⟨16, "DU/1994/344"⟩, ⟨16, "DU/1994/685"⟩, ⟨16, "DU/1995/390"⟩, ⟨16, "DU/1996/402"⟩, ⟨16, "DU/1996/647"⟩, ⟨16, "DU/1991/18"⟩, ⟨19, "DU/1990/124"⟩, ⟨19, "DU/1994/471"⟩, ⟨81, "DU/1996/74"⟩, ⟨85, "DU/1990/124"⟩, ⟨85, "DU/1994/471"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_43

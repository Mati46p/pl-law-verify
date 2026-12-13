import PlLaw.Ext

/-! DU/1993/78: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_78
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/458" => .uchylony
  | "DU/1956/61" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1969/95" => .uchylony
  | "DU/1989/158" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/199" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/518" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/473" => .uchylony
  | "DU/1992/428" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1950/489"⟩, ⟨18, "DU/1964/93"⟩, ⟨32, "DU/1990/95"⟩, ⟨32, "DU/1990/191"⟩, ⟨32, "DU/1990/199"⟩, ⟨32, "DU/1990/253"⟩, ⟨32, "DU/1992/428"⟩, ⟨32, "DU/1992/499"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/1950/458"⟩, ⟨17, "DU/1956/61"⟩, ⟨17, "DU/1989/158"⟩, ⟨32, "DU/1990/518"⟩, ⟨32, "DU/1991/18"⟩, ⟨32, "DU/1991/473"⟩, ⟨36, "DU/1956/61"⟩, ⟨36, "DU/1969/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_78

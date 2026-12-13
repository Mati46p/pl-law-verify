import PlLaw.Ext

/-! DU/1992/428: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_428
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/199" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/518" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/473" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/274" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨34, "DU/1990/95"⟩, ⟨34, "DU/1990/191"⟩, ⟨34, "DU/1990/199"⟩, ⟨34, "DU/1990/253"⟩, ⟨103, "DU/1982/214"⟩, ⟨103, "DU/1984/187"⟩, ⟨103, "DU/1988/132"⟩, ⟨103, "DU/1989/178"⟩, ⟨103, "DU/1989/182"⟩, ⟨103, "DU/1990/121"⟩, ⟨103, "DU/1991/234"⟩, ⟨103, "DU/1991/400"⟩, ⟨103, "DU/1991/425"⟩, ⟨103, "DU/1992/254"⟩, ⟨104, "DU/1990/95"⟩, ⟨104, "DU/1990/191"⟩, ⟨104, "DU/1990/199"⟩, ⟨104, "DU/1990/253"⟩, ⟨111, "DU/1990/95"⟩, ⟨111, "DU/1990/191"⟩, ⟨111, "DU/1990/199"⟩, ⟨111, "DU/1990/253"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/1990/518"⟩, ⟨34, "DU/1991/18"⟩, ⟨34, "DU/1991/473"⟩, ⟨96, "DU/1992/274"⟩, ⟨103, "DU/1989/24"⟩, ⟨104, "DU/1990/518"⟩, ⟨104, "DU/1991/18"⟩, ⟨104, "DU/1991/473"⟩, ⟨111, "DU/1990/518"⟩, ⟨111, "DU/1991/18"⟩, ⟨111, "DU/1991/473"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_428

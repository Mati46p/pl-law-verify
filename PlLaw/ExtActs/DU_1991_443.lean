import PlLaw.Ext

/-! DU/1991/443: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_443
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/262" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/138" => .uchylony
  | "DU/1990/153" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/517" => .obowiazujacy
  | "DU/1991/103" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/371" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/198"⟩, ⟨0, "DU/1990/306"⟩, ⟨0, "DU/1990/517"⟩, ⟨0, "DU/1991/234"⟩, ⟨3, "DU/1990/306"⟩, ⟨3, "DU/1991/371"⟩, ⟨6, "DU/1991/234"⟩, ⟨9, "DU/1981/101"⟩, ⟨9, "DU/1982/214"⟩, ⟨9, "DU/1987/123"⟩, ⟨9, "DU/1989/178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/138"⟩, ⟨0, "DU/1985/137"⟩, ⟨3, "DU/1990/153"⟩, ⟨3, "DU/1984/241"⟩, ⟨6, "DU/1991/103"⟩, ⟨6, "DU/1985/138"⟩, ⟨9, "DU/1985/98"⟩, ⟨9, "DU/1985/262"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_443

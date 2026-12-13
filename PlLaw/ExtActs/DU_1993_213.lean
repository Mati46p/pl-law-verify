import PlLaw.Ext

/-! DU/1993/213: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_213
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1989/435" => .uchylony
  | "DU/1990/138" => .uchylony
  | "DU/1990/153" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/517" => .obowiazujacy
  | "DU/1991/103" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/371" => .obowiazujacy
  | "DU/1991/443" => .obowiazujacy
  | "DU/1991/470" => .uchylony
  | "DU/1991/491" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/198"⟩, ⟨0, "DU/1990/306"⟩, ⟨0, "DU/1990/517"⟩, ⟨0, "DU/1991/234"⟩, ⟨0, "DU/1991/443"⟩, ⟨37, "DU/1991/234"⟩, ⟨37, "DU/1991/443"⟩, ⟨71, "DU/1990/306"⟩, ⟨71, "DU/1991/371"⟩, ⟨71, "DU/1991/443"⟩, ⟨84, "DU/1990/306"⟩, ⟨87, "DU/1990/306"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/138"⟩, ⟨0, "DU/1985/137"⟩, ⟨37, "DU/1991/103"⟩, ⟨37, "DU/1991/491"⟩, ⟨37, "DU/1985/138"⟩, ⟨71, "DU/1990/153"⟩, ⟨71, "DU/1991/491"⟩, ⟨71, "DU/1984/241"⟩, ⟨83, "DU/1991/470"⟩, ⟨83, "DU/1985/98"⟩, ⟨84, "DU/1989/435"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_213

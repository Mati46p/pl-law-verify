import PlLaw.Ext

/-! DU/1996/585: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_585
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1976/235" => .uchylony
  | "DU/1989/250" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/474" => .obowiazujacy
  | "DU/1993/342" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1995/17" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/3"⟩, ⟨0, "DU/1991/24"⟩, ⟨45, "DU/1990/206"⟩, ⟨45, "DU/1991/474"⟩, ⟨45, "DU/1996/461"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1993/342"⟩, ⟨0, "DU/1995/17"⟩, ⟨45, "DU/1989/250"⟩, ⟨45, "DU/1995/17"⟩, ⟨45, "DU/1976/235"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_585

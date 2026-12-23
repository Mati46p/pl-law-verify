import PlLaw.Ext

/-! DU/1994/3: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_3
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/464"⟩, ⟨48, "DU/1981/122"⟩, ⟨49, "DU/1984/268"⟩, ⟨51, "DU/1989/154"⟩, ⟨56, "DU/1990/191"⟩, ⟨58, "DU/1991/24"⟩, ⟨59, "DU/1991/287"⟩, ⟨60, "DU/1991/425"⟩, ⟨61, "DU/1991/444"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨50, "DU/1985/170"⟩, ⟨57, "DU/1990/385"⟩, ⟨79, "DU/1985/99"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_3

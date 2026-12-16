import PlLaw.Ext

/-! DU/1994/547: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_547
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/258" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨79, "DU/1964/296"⟩, ⟨162, "DU/1974/141"⟩, ⟨165, "DU/1974/141"⟩, ⟨169, "DU/1974/141"⟩, ⟨170, "DU/1974/141"⟩, ⟨178, "DU/1974/141"⟩, ⟨181, "DU/1974/141"⟩, ⟨185, "DU/1974/141"⟩, ⟨188, "DU/1974/141"⟩, ⟨192, "DU/1982/19"⟩, ⟨201, "DU/1974/141"⟩, ⟨203, "DU/1991/350"⟩, ⟨213, "DU/1992/86"⟩, ⟨220, "DU/1974/141"⟩, ⟨224, "DU/1986/201"⟩, ⟨226, "DU/1981/122"⟩, ⟨226, "DU/1992/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨193, "DU/1991/258"⟩, ⟨225, "DU/1994/368"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_547

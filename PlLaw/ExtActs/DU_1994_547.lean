import PlLaw.Ext

/-! DU/1994/547: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_547
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1984/25" => .uchylony
  | "DU/1991/258" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨3, "DU/1974/141"⟩, ⟨6, "DU/1974/141"⟩, ⟨9, "DU/1974/141"⟩, ⟨10, "DU/1974/141"⟩, ⟨18, "DU/1974/141"⟩, ⟨22, "DU/1974/141"⟩, ⟨26, "DU/1974/141"⟩, ⟨29, "DU/1974/141"⟩, ⟨33, "DU/1982/19"⟩, ⟨44, "DU/1991/350"⟩, ⟨54, "DU/1992/86"⟩, ⟨61, "DU/1974/141"⟩, ⟨65, "DU/1986/201"⟩, ⟨68, "DU/1981/122"⟩, ⟨68, "DU/1992/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/1991/258"⟩, ⟨64, "DU/1984/25"⟩, ⟨66, "DU/1994/368"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_547

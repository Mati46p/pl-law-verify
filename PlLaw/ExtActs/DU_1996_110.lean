import PlLaw.Ext

/-! DU/1996/110: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_110
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1963/116" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/105" => .uchylony
  | "DU/1983/163" => .obowiazujacy
  | "DU/1985/85" => .obowiazujacy
  | "DU/1986/70" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1991/178" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨2, "DU/1974/141"⟩, ⟨10, "DU/1974/141"⟩, ⟨119, "DU/1974/141"⟩, ⟨512, "DU/1974/141"⟩, ⟨611, "DU/1974/141"⟩, ⟨629, "DU/1974/141"⟩, ⟨630, "DU/1974/141"⟩, ⟨634, "DU/1974/141"⟩, ⟨638, "DU/1974/141"⟩, ⟨641, "DU/1974/141"⟩, ⟨643, "DU/1974/141"⟩, ⟨644, "DU/1974/141"⟩, ⟨646, "DU/1974/141"⟩, ⟨648, "DU/1974/141"⟩, ⟨650, "DU/1974/141"⟩, ⟨652, "DU/1974/141"⟩, ⟨653, "DU/1974/141"⟩, ⟨655, "DU/1974/141"⟩, ⟨656, "DU/1974/141"⟩, ⟨657, "DU/1974/141"⟩, ⟨658, "DU/1974/141"⟩, ⟨659, "DU/1974/141"⟩, ⟨663, "DU/1974/141"⟩, ⟨681, "DU/1974/141"⟩, ⟨682, "DU/1964/296"⟩, ⟨713, "DU/1983/163"⟩, ⟨713, "DU/1974/141"⟩, ⟨714, "DU/1985/85"⟩, ⟨723, "DU/1974/141"⟩, ⟨724, "DU/1991/234"⟩, ⟨727, "DU/1974/141"⟩, ⟨732, "DU/1974/141"⟩, ⟨734, "DU/1974/141"⟩, ⟨736, "DU/1974/141"⟩, ⟨737, "DU/1974/141"⟩, ⟨738, "DU/1974/141"⟩, ⟨739, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨674, "DU/1963/116"⟩, ⟨689, "DU/1975/105"⟩, ⟨715, "DU/1986/70"⟩, ⟨718, "DU/1990/19"⟩, ⟨723, "DU/1991/178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_110

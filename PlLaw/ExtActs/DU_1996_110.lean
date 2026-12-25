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
  | "DU/1981/123" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/163" => .obowiazujacy
  | "DU/1985/85" => .obowiazujacy
  | "DU/1986/70" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1991/178" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨218, "DU/1974/141"⟩, ⟨219, "DU/1974/141"⟩, ⟨220, "DU/1974/141"⟩, ⟨224, "DU/1974/141"⟩, ⟨228, "DU/1974/141"⟩, ⟨231, "DU/1994/547"⟩, ⟨231, "DU/1974/141"⟩, ⟨233, "DU/1974/141"⟩, ⟨234, "DU/1974/141"⟩, ⟨236, "DU/1974/141"⟩, ⟨238, "DU/1974/141"⟩, ⟨240, "DU/1974/141"⟩, ⟨242, "DU/1974/141"⟩, ⟨243, "DU/1974/141"⟩, ⟨245, "DU/1974/141"⟩, ⟨246, "DU/1974/141"⟩, ⟨247, "DU/1974/141"⟩, ⟨248, "DU/1974/141"⟩, ⟨249, "DU/1974/141"⟩, ⟨253, "DU/1974/141"⟩, ⟨272, "DU/1974/141"⟩, ⟨273, "DU/1964/296"⟩, ⟨286, "DU/1981/123"⟩, ⟨287, "DU/1982/210"⟩, ⟨288, "DU/1983/163"⟩, ⟨288, "DU/1974/141"⟩, ⟨289, "DU/1985/85"⟩, ⟨297, "DU/1974/141"⟩, ⟨298, "DU/1991/234"⟩, ⟨303, "DU/1974/141"⟩, ⟨305, "DU/1974/141"⟩, ⟨306, "DU/1974/141"⟩, ⟨307, "DU/1974/141"⟩, ⟨308, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨265, "DU/1963/116"⟩, ⟨275, "DU/1975/105"⟩, ⟨276, "DU/1981/23"⟩, ⟨290, "DU/1986/70"⟩, ⟨293, "DU/1990/19"⟩, ⟨296, "DU/1990/385"⟩, ⟨297, "DU/1991/178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_110

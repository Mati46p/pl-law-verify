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
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨222, "DU/1974/141"⟩, ⟨223, "DU/1974/141"⟩, ⟨224, "DU/1974/141"⟩, ⟨228, "DU/1974/141"⟩, ⟨232, "DU/1974/141"⟩, ⟨235, "DU/1994/547"⟩, ⟨235, "DU/1974/141"⟩, ⟨237, "DU/1974/141"⟩, ⟨238, "DU/1974/141"⟩, ⟨240, "DU/1974/141"⟩, ⟨242, "DU/1974/141"⟩, ⟨244, "DU/1974/141"⟩, ⟨246, "DU/1974/141"⟩, ⟨247, "DU/1974/141"⟩, ⟨249, "DU/1974/141"⟩, ⟨250, "DU/1974/141"⟩, ⟨251, "DU/1974/141"⟩, ⟨252, "DU/1974/141"⟩, ⟨253, "DU/1974/141"⟩, ⟨257, "DU/1974/141"⟩, ⟨276, "DU/1974/141"⟩, ⟨277, "DU/1964/296"⟩, ⟨290, "DU/1981/123"⟩, ⟨291, "DU/1982/210"⟩, ⟨292, "DU/1983/163"⟩, ⟨292, "DU/1974/141"⟩, ⟨293, "DU/1985/85"⟩, ⟨301, "DU/1974/141"⟩, ⟨302, "DU/1991/234"⟩, ⟨307, "DU/1974/141"⟩, ⟨309, "DU/1974/141"⟩, ⟨310, "DU/1974/141"⟩, ⟨311, "DU/1974/141"⟩, ⟨312, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨269, "DU/1963/116"⟩, ⟨279, "DU/1975/105"⟩, ⟨280, "DU/1981/23"⟩, ⟨294, "DU/1986/70"⟩, ⟨297, "DU/1990/19"⟩, ⟨300, "DU/1990/385"⟩, ⟨301, "DU/1991/178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_110

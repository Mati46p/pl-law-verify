import PlLaw.Ext

/-! DU/2002/1673: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1673
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1973/225" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/105" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2025/1083" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1998/887"⟩, ⟨13, "DU/1999/636"⟩, ⟨14, "DU/1998/1118"⟩, ⟨37, "DU/1964/93"⟩, ⟨38, "DU/2011/235"⟩, ⟨39, "DU/1964/93"⟩, ⟨46, "DU/1998/887"⟩, ⟨46, "DU/1964/93"⟩, ⟨51, "DU/1998/887"⟩, ⟨52, "DU/1974/141"⟩, ⟨59, "DU/1964/93"⟩, ⟨60, "DU/1964/93"⟩, ⟨61, "DU/2011/235"⟩, ⟨67, "DU/1964/93"⟩, ⟨68, "DU/1998/887"⟩, ⟨68, "DU/1964/93"⟩, ⟨71, "DU/1974/141"⟩, ⟨72, "DU/1974/141"⟩, ⟨89, "DU/1998/887"⟩, ⟨195, "DU/2011/696"⟩, ⟨380, "DU/1960/168"⟩, ⟨441, "DU/2025/620"⟩, ⟨442, "DU/2025/1083"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨433, "DU/1973/225"⟩, ⟨434, "DU/1975/105"⟩, ⟨435, "DU/1975/232"⟩, ⟨437, "DU/1976/235"⟩, ⟨438, "DU/1989/156"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1673

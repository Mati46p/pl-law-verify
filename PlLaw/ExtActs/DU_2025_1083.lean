import PlLaw.Ext

/-! DU/2025/1083: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1083
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨20, "DU/1999/636"⟩, ⟨20, "DU/2018/646"⟩, ⟨20, "DU/1998/887"⟩, ⟨21, "DU/2002/1673"⟩, ⟨22, "DU/1998/887"⟩, ⟨23, "DU/1998/887"⟩, ⟨24, "DU/1998/887"⟩, ⟨25, "DU/2004/2135"⟩, ⟨26, "DU/1998/887"⟩, ⟨31, "DU/2015/1569"⟩, ⟨32, "DU/2024/858"⟩, ⟨35, "DU/1999/636"⟩, ⟨35, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1083

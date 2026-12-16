import PlLaw.Ext

/-! DU/2026/473: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_473
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2007/589"⟩, ⟨26, "DU/2016/868"⟩, ⟨55, "DU/1964/296"⟩, ⟨57, "DU/2007/589"⟩, ⟨70, "DU/1974/141"⟩, ⟨80, "DU/1997/926"⟩, ⟨88, "DU/1998/887"⟩, ⟨98, "DU/2001/1148"⟩, ⟨101, "DU/2005/1398"⟩, ⟨105, "DU/2025/621"⟩, ⟨106, "DU/2007/589"⟩, ⟨107, "DU/2007/589"⟩, ⟨119, "DU/2019/2019"⟩, ⟨155, "DU/1964/296"⟩, ⟨155, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_473

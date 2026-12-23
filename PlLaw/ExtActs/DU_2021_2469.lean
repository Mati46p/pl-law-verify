import PlLaw.Ext

/-! DU/2021/2469: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2469
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1916"⟩, ⟨9, "DU/1982/230"⟩, ⟨25, "DU/1997/943"⟩, ⟨26, "DU/2005/1485"⟩, ⟨43, "DU/2015/1916"⟩, ⟨44, "DU/2021/2105"⟩, ⟨71, "DU/2017/599"⟩, ⟨77, "DU/2017/599"⟩, ⟨81, "DU/2017/599"⟩, ⟨95, "DU/1974/141"⟩, ⟨96, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2469

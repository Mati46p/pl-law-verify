import PlLaw.Ext

/-! DU/2015/1087: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1087
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/2011/654"⟩, ⟨109, "DU/1964/59"⟩, ⟨118, "DU/1964/59"⟩, ⟨172, "DU/1964/59"⟩, ⟨221, "DU/1964/59"⟩, ⟨232, "DU/1964/59"⟩, ⟨236, "DU/1964/59"⟩, ⟨238, "DU/1964/59"⟩, ⟨239, "DU/1964/59"⟩, ⟨260, "DU/1964/59"⟩, ⟨261, "DU/1964/59"⟩, ⟨577, "DU/2011/654"⟩, ⟨579, "DU/2011/654"⟩, ⟨620, "DU/1974/141"⟩, ⟨704, "DU/2011/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1087

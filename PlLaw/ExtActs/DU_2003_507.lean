import PlLaw.Ext

/-! DU/2003/507: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_507
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/34" => .obowiazujacy
  | "DU/1995/487" => .uchylony
  | "DU/2011/112" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2011/112"⟩, ⟨22, "DU/2011/112"⟩, ⟨27, "DU/2011/112"⟩, ⟨28, "DU/2011/112"⟩, ⟨29, "DU/2011/112"⟩, ⟨40, "DU/2011/112"⟩, ⟨46, "DU/2011/112"⟩, ⟨59, "DU/2011/112"⟩, ⟨60, "DU/2011/112"⟩, ⟨104, "DU/2011/112"⟩, ⟨106, "DU/2011/112"⟩, ⟨108, "DU/2011/112"⟩, ⟨112, "DU/2011/112"⟩, ⟨200, "DU/2011/112"⟩, ⟨252, "DU/2011/112"⟩, ⟨314, "DU/1993/34"⟩, ⟨439, "DU/2011/112"⟩, ⟨440, "DU/2011/112"⟩, ⟨447, "DU/2011/112"⟩, ⟨448, "DU/2011/112"⟩, ⟨463, "DU/2011/112"⟩, ⟨464, "DU/2011/112"⟩, ⟨465, "DU/2011/112"⟩, ⟨476, "DU/2024/1907"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨474, "DU/1995/487"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_507

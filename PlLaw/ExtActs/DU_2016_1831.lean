import PlLaw.Ext

/-! DU/2016/1831: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1831
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/127" => .obowiazujacy
  | "DU/2016/1222" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1764" => .uchylony
  | "DU/2016/65" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2001/1198"⟩, ⟨48, "DU/2016/65"⟩, ⟨80, "DU/2016/1579"⟩, ⟨80, "DU/2004/2702"⟩, ⟨123, "DU/2005/127"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2016/1764"⟩, ⟨80, "DU/2016/1222"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1831

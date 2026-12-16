import PlLaw.Ext

/-! DU/2000/1268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1939/419" => .uchylony
  | "DU/1950/336" => .obowiazujacy
  | "DU/1959/169" => .uchylony
  | "DU/1959/170" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1961/318" => .uchylony
  | "DU/1961/320" => .obowiazujacy
  | "DU/1962/153" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1963/169" => .obowiazujacy
  | "DU/1963/279" => .uchylony
  | "DU/1966/150" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/110" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1950/336"⟩, ⟨12, "DU/1959/62"⟩, ⟨45, "DU/1961/320"⟩, ⟨79, "DU/1963/169"⟩, ⟨92, "DU/1966/151"⟩, ⟨111, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1939/419"⟩, ⟨36, "DU/1959/169"⟩, ⟨37, "DU/1959/170"⟩, ⟨40, "DU/1961/318"⟩, ⟨53, "DU/1962/48"⟩, ⟨65, "DU/1962/153"⟩, ⟨80, "DU/1963/279"⟩, ⟨84, "DU/1966/150"⟩, ⟨101, "DU/1967/110"⟩, ⟨106, "DU/1970/245"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1268

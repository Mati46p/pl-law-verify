import PlLaw.Ext

/-! DU/2016/2295: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2295
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/191" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/603" => .uchylony
  | "DU/2016/65" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2016/65"⟩, ⟨5, "DU/2016/960"⟩, ⟨5, "DU/1991/400"⟩, ⟨6, "DU/2016/298"⟩, ⟨6, "DU/2016/904"⟩, ⟨6, "DU/2016/2138"⟩, ⟨6, "DU/1991/351"⟩, ⟨12, "DU/2016/65"⟩, ⟨110, "DU/2016/2138"⟩, ⟨110, "DU/2016/2255"⟩, ⟨110, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2016/603"⟩, ⟨6, "DU/2016/191"⟩, ⟨110, "DU/2016/1666"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2295
